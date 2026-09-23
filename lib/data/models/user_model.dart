import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/user.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

Map<String, dynamic> _normalizeUserJson(Map<String, dynamic> json) {
  return {
    'id': json['id']?.toString() ?? '',
    'email': json['email'] ?? '',
    'displayName': json['displayName'],
    'photoUrl': json['photoUrl'],
    'createdAt': json['createdAt'] is int ? json['createdAt'] : 0,
    'lastLoginAt': json['lastLoginAt'] is int ? json['lastLoginAt'] : 0,
    'isAnonymous': json['isAnonymous'] == true,
  };
}

@freezed
abstract class UserModel with _$UserModel {
  const UserModel._();

  const factory UserModel({
    required String id,
    required String email,
    String? displayName,
    String? photoUrl,
    required int createdAt,
    required int lastLoginAt,
    @Default(false) bool isAnonymous,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(_normalizeUserJson(json));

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
