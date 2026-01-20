class User {
  final int id;
  final String name;
  final String username;
  final String email;
  final String? phoneNumber;
  final String role;
  final bool isSuspended;
  final String? suspensionNote;
  final DateTime? suspendedUntil;
  final DateTime createdAt;
  final DateTime updatedAt;

  User({
    required this.id,
    required this.name,
    required this.username,
    required this.email,
    this.phoneNumber,
    required this.role,
    required this.isSuspended,
    this.suspensionNote,
    this.suspendedUntil,
    required this.createdAt,
    required this.updatedAt,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      username: json['username'] ?? '',
      email: json['email'] ?? '',
      phoneNumber: json['phone_number'] ?? json['phoneNumber'],
      role: json['role'] ?? 'user',
      isSuspended: json['is_suspended'] ?? false,
      suspensionNote: json['suspension_note'] ?? json['suspensionNote'],
      suspendedUntil: json['suspended_until'] != null
          ? DateTime.tryParse(json['suspended_until'])
          : null,
      createdAt: DateTime.parse(json['created_at'] ?? json['createdAt'] ?? DateTime.now().toString()),
      updatedAt: DateTime.parse(json['updated_at'] ?? json['updatedAt'] ?? DateTime.now().toString()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'username': username,
      'email': email,
      'phone_number': phoneNumber,
      'role': role,
      'is_suspended': isSuspended,
      'suspension_note': suspensionNote,
      'suspended_until': suspendedUntil?.toIso8601String(),
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  User copyWith({
    int? id,
    String? name,
    String? username,
    String? email,
    String? phoneNumber,
    String? role,
    bool? isSuspended,
    String? suspensionNote,
    DateTime? suspendedUntil,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      username: username ?? this.username,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      role: role ?? this.role,
      isSuspended: isSuspended ?? this.isSuspended,
      suspensionNote: suspensionNote ?? this.suspensionNote,
      suspendedUntil: suspendedUntil ?? this.suspendedUntil,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  bool get isAdmin => role == 'admin';
  bool get isActive => !isSuspended;
}