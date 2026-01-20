class Item {
  final int id;
  final String name;
  final String? description;
  final double? price;
  final int? quantity;
  final int userId;
  final DateTime createdAt;
  final DateTime updatedAt;

  Item({
    required this.id,
    required this.name,
    this.description,
    this.price,
    this.quantity,
    required this.userId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Item.fromJson(Map<String, dynamic> json) {
    return Item(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      description: json['description'],
      price: json['price'] != null ? (json['price'] is double ? json['price'] : double.tryParse(json['price'].toString())) : null,
      quantity: json['quantity'] != null ? (json['quantity'] is int ? json['quantity'] : int.tryParse(json['quantity'].toString())) : null,
      userId: json['user_id'] ?? json['userId'] ?? 0,
      createdAt: DateTime.parse(json['created_at'] ?? json['createdAt'] ?? DateTime.now().toString()),
      updatedAt: DateTime.parse(json['updated_at'] ?? json['updatedAt'] ?? DateTime.now().toString()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
      'price': price,
      'quantity': quantity,
      'user_id': userId,
    };
  }

  Item copyWith({
    int? id,
    String? name,
    String? description,
    double? price,
    int? quantity,
    int? userId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Item(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
      userId: userId ?? this.userId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  bool get isInStock => (quantity ?? 0) > 0;
  double get totalValue => (price ?? 0) * (quantity ?? 0);
}