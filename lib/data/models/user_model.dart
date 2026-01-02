import '../../domain/entities/user.dart';

class UserModel extends User {
  UserModel({
    required String id,
    required String email, // Fixed param
    String? displayName,
    String? photoUrl,
    required int createdAt,
    required int lastLoginAt,
    bool isAnonymous = false,
  }) : super(
          id: id,
          email: email,
          displayName: displayName,
          photoUrl: photoUrl,
          createdAt: createdAt,
          lastLoginAt: lastLoginAt,
          isAnonymous: isAnonymous,
        );

  factory UserModel.fromJson(String id, Map<String, dynamic> json) {
    return UserModel(
      id: id,
      email: json['email'] ?? '',
      displayName: json['displayName'],
      photoUrl: json['photoUrl'],
      createdAt: json['createdAt'] ?? 0,
      lastLoginAt: json['lastLoginAt'] ?? 0,
      isAnonymous: json['isAnonymous'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'displayName': displayName,
      'photoUrl': photoUrl,
      'createdAt': createdAt,
      'lastLoginAt': lastLoginAt,
      'isAnonymous': isAnonymous,
    };
  }

  factory UserModel.fromEntity(User user) {
    return UserModel(
      id: user.id,
      email: user.email,
      displayName: user.displayName,
      photoUrl: user.photoUrl,
      createdAt: user.createdAt,
      lastLoginAt: user.lastLoginAt,
      isAnonymous: user.isAnonymous,
    );
  }

  User toEntity() {
    return User(
      id: id,
      email: email,
      displayName: displayName,
      photoUrl: photoUrl,
      createdAt: createdAt,
      lastLoginAt: lastLoginAt,
      isAnonymous: isAnonymous,
    );
  }
}
