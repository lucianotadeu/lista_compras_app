import 'package:cloud_firestore/cloud_firestore.dart';

class ShoppingList {
  String id;
  String name;
  DateTime createdAt;
  int itemCount;
  int completedCount;

  ShoppingList({
    required this.id,
    required this.name,
    DateTime? createdAt,
    this.itemCount = 0,
    this.completedCount = 0,
  }) : createdAt = createdAt ?? DateTime.now();

  // Converter de Firestore Document para ShoppingList
  factory ShoppingList.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return ShoppingList(
      id: doc.id,
      name: data['name'] ?? '',
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      itemCount: data['itemCount'] ?? 0,
      completedCount: data['completedCount'] ?? 0,
    );
  }

  // Converter ShoppingList para Map (para salvar no Firestore)
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'createdAt': Timestamp.fromDate(createdAt),
      'itemCount': itemCount,
      'completedCount': completedCount,
    };
  }

  // Criar cópia com modificações
  ShoppingList copyWith({
    String? id,
    String? name,
    DateTime? createdAt,
    int? itemCount,
    int? completedCount,
  }) {
    return ShoppingList(
      id: id ?? this.id,
      name: name ?? this.name,
      createdAt: createdAt ?? this.createdAt,
      itemCount: itemCount ?? this.itemCount,
      completedCount: completedCount ?? this.completedCount,
    );
  }
}
