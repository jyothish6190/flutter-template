// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserModel _$UserModelFromJson(Map<String, dynamic> json) => _UserModel(
  id: json['id'] as String,
  email: json['email'] as String,
  displayName: json['displayName'] as String?,
  photoUrl: json['photoUrl'] as String?,
  createdAt: (json['createdAt'] as num).toInt(),
  lastLoginAt: (json['lastLoginAt'] as num).toInt(),
  isAnonymous: json['isAnonymous'] as bool? ?? false,
);

Map<String, dynamic> _$UserModelToJson(_UserModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      if (instance.displayName case final value?) 'displayName': value,
      if (instance.photoUrl case final value?) 'photoUrl': value,
      'createdAt': instance.createdAt,
      'lastLoginAt': instance.lastLoginAt,
      'isAnonymous': instance.isAnonymous,
    };
