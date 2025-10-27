import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/shopping_list.dart';
import '../models/shopping_item.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Habilitar persistência offline
  FirestoreService() {
    _firestore.settings = const Settings(
      persistenceEnabled: true,
    );
  }

  // ==================== LISTAS DE COMPRAS ====================

  // Obter referência das listas de compras do usuário
  CollectionReference _getListsCollection(String userId) {
    return _firestore
        .collection('users')
        .doc(userId)
        .collection('shopping_lists');
  }

  // Stream de listas de compras (em tempo real)
  Stream<List<ShoppingList>> getShoppingListsStream(String userId) {
    return _getListsCollection(userId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => ShoppingList.fromFirestore(doc))
          .toList();
    });
  }

  // Criar nova lista de compras
  Future<String> createShoppingList(String userId, String name) async {
    DocumentReference docRef = await _getListsCollection(userId).add({
      'name': name,
      'createdAt': FieldValue.serverTimestamp(),
      'itemCount': 0,
      'completedCount': 0,
    });
    return docRef.id;
  }

  // Atualizar lista de compras
  Future<void> updateShoppingList(
    String userId,
    String listId,
    String newName,
  ) async {
    await _getListsCollection(userId).doc(listId).update({
      'name': newName,
    });
  }

  // Deletar lista de compras (e todos os itens)
  Future<void> deleteShoppingList(String userId, String listId) async {
    // Deletar todos os itens primeiro
    final items = await _getItemsCollection(userId, listId).get();
    for (var doc in items.docs) {
      await doc.reference.delete();
    }

    // Deletar a lista
    await _getListsCollection(userId).doc(listId).delete();
  }

  // ==================== ITENS DA LISTA ====================

  // Obter referência dos itens de uma lista
  CollectionReference _getItemsCollection(String userId, String listId) {
    return _getListsCollection(userId).doc(listId).collection('items');
  }

  // Stream de itens de uma lista (em tempo real)
  Stream<List<ShoppingItem>> getItemsStream(String userId, String listId) {
    return _getItemsCollection(userId, listId)
        .orderBy('createdAt', descending: false)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => ShoppingItem.fromFirestore(doc))
          .toList();
    });
  }

  // Adicionar item à lista
  Future<String> addItem(
    String userId,
    String listId,
    String name,
    int quantity,
  ) async {
    // Adicionar item
    DocumentReference docRef = await _getItemsCollection(userId, listId).add({
      'name': name,
      'quantity': quantity,
      'isCompleted': false,
      'createdAt': FieldValue.serverTimestamp(),
    });

    // Atualizar contador de itens na lista
    await _updateListCounters(userId, listId);

    return docRef.id;
  }

  // Atualizar item
  Future<void> updateItem(
    String userId,
    String listId,
    String itemId, {
    String? name,
    int? quantity,
    bool? isCompleted,
  }) async {
    Map<String, dynamic> updates = {};
    if (name != null) updates['name'] = name;
    if (quantity != null) updates['quantity'] = quantity;
    if (isCompleted != null) updates['isCompleted'] = isCompleted;

    await _getItemsCollection(userId, listId).doc(itemId).update(updates);

    // Atualizar contador de itens completados
    if (isCompleted != null) {
      await _updateListCounters(userId, listId);
    }
  }

  // Alternar status de conclusão do item
  Future<void> toggleItemCompleted(
    String userId,
    String listId,
    String itemId,
    bool currentStatus,
  ) async {
    await updateItem(
      userId,
      listId,
      itemId,
      isCompleted: !currentStatus,
    );
  }

  // Deletar item
  Future<void> deleteItem(
    String userId,
    String listId,
    String itemId,
  ) async {
    await _getItemsCollection(userId, listId).doc(itemId).delete();

    // Atualizar contador de itens na lista
    await _updateListCounters(userId, listId);
  }

  // Atualizar contadores da lista (total e completados)
  Future<void> _updateListCounters(String userId, String listId) async {
    final itemsSnapshot = await _getItemsCollection(userId, listId).get();
    
    int totalItems = itemsSnapshot.docs.length;
    int completedItems = itemsSnapshot.docs
        .where((doc) => (doc.data() as Map<String, dynamic>)['isCompleted'] == true)
        .length;

    await _getListsCollection(userId).doc(listId).update({
      'itemCount': totalItems,
      'completedCount': completedItems,
    });
  }

  // ==================== OPERAÇÕES EM LOTE ====================

  // Marcar todos os itens como completados
  Future<void> markAllItemsCompleted(
    String userId,
    String listId,
    bool completed,
  ) async {
    final itemsSnapshot = await _getItemsCollection(userId, listId).get();
    
    WriteBatch batch = _firestore.batch();
    
    for (var doc in itemsSnapshot.docs) {
      batch.update(doc.reference, {'isCompleted': completed});
    }

    await batch.commit();
    await _updateListCounters(userId, listId);
  }

  // Deletar todos os itens completados
  Future<void> deleteCompletedItems(String userId, String listId) async {
    final itemsSnapshot = await _getItemsCollection(userId, listId)
        .where('isCompleted', isEqualTo: true)
        .get();
    
    WriteBatch batch = _firestore.batch();
    
    for (var doc in itemsSnapshot.docs) {
      batch.delete(doc.reference);
    }

    await batch.commit();
    await _updateListCounters(userId, listId);
  }

  // ==================== BUSCA E FILTROS ====================

  // Buscar listas por nome
  Future<List<ShoppingList>> searchLists(String userId, String query) async {
    final snapshot = await _getListsCollection(userId)
        .orderBy('name')
        .startAt([query])
        .endAt([query + '\uf8ff'])
        .get();

    return snapshot.docs
        .map((doc) => ShoppingList.fromFirestore(doc))
        .toList();
  }

  // Obter estatísticas do usuário
  Future<Map<String, dynamic>> getUserStats(String userId) async {
    final listsSnapshot = await _getListsCollection(userId).get();
    
    int totalLists = listsSnapshot.docs.length;
    int totalItems = 0;
    int completedItems = 0;

    for (var listDoc in listsSnapshot.docs) {
      final data = listDoc.data() as Map<String, dynamic>;
      totalItems += (data['itemCount'] ?? 0) as int;
      completedItems += (data['completedCount'] ?? 0) as int;
    }

    return {
      'totalLists': totalLists,
      'totalItems': totalItems,
      'completedItems': completedItems,
      'completionRate': totalItems > 0 ? (completedItems / totalItems * 100).toStringAsFixed(1) : '0.0',
    };
  }
}
