class User {
  final String id;
  final String email;
  final String? displayName;
  final String? photoUrl;
  final int createdAt;
  final int lastLoginAt;
  final bool isAnonymous;

  User({
    required this.id,
    required this.email,
    this.displayName,
    this.photoUrl,
    required this.createdAt,
    required this.lastLoginAt,
    this.isAnonymous = false,
  });
  
  User copyWith({
    String? id,
    String? email,
    String? displayName,
    String? photoUrl,
    int? createdAt,
    int? lastLoginAt,
    bool? isAnonymous,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      photoUrl: photoUrl ?? this.photoUrl,
      createdAt: createdAt ?? this.createdAt,
      lastLoginAt: lastLoginAt ?? this.lastLoginAt,
      isAnonymous: isAnonymous ?? this.isAnonymous,
    );
  }
}
