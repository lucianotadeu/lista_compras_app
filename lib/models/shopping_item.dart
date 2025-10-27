import 'package:cloud_firestore/cloud_firestore.dart';

class ShoppingItem {
  String id;
  String name;
  int quantity;
  bool isCompleted;
  DateTime createdAt;

  ShoppingItem({
    required this.id,
    required this.name,
    this.quantity = 1,
    this.isCompleted = false,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  // Converter de Firestore Document para ShoppingItem
  factory ShoppingItem.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return ShoppingItem(
      id: doc.id,
      name: data['name'] ?? '',
      quantity: data['quantity'] ?? 1,
      isCompleted: data['isCompleted'] ?? false,
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  // Converter ShoppingItem para Map (para salvar no Firestore)
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'quantity': quantity,
      'isCompleted': isCompleted,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  // Criar cópia com modificações
  ShoppingItem copyWith({
    String? id,
    String? name,
    int? quantity,
    bool? isCompleted,
    DateTime? createdAt,
  }) {
    return ShoppingItem(
      id: id ?? this.id,
      name: name ?? this.name,
      quantity: quantity ?? this.quantity,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
