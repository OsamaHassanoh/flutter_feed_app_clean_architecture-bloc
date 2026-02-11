// Data Layer - DTO

import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/user_entity.dart';

part 'user_dto.g.dart';

@JsonSerializable()
class UserDTO {
  final String id;
  final String username;

  @JsonKey(name: 'profile_image_url')
  final String profileImageUrl;

  const UserDTO({
    required this.id,
    required this.username,
    required this.profileImageUrl,
  });

  factory UserDTO.fromJson(Map<String, dynamic> json) =>
      _$UserDTOFromJson(json);

  Map<String, dynamic> toJson() => _$UserDTOToJson(this);

  /// Convert DTO to Entity
  UserEntity toEntity() {
    return UserEntity(
      id: id,
      username: username,
      profileImageUrl: profileImageUrl,
    );
  }
}
