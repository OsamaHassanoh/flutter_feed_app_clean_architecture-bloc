// Domain Layer - Pure Dart Entity

import 'package:equatable/equatable.dart';

/// User Entity
/// Represents a user in the system
class UserEntity extends Equatable {
  final String id;
  final String username;
  final String profileImageUrl;

  const UserEntity({
    required this.id,
    required this.username,
    required this.profileImageUrl,
  });

  UserEntity copyWith({
    String? id,
    String? username,
    String? profileImageUrl,
  }) {
    return UserEntity(
      id: id ?? this.id,
      username: username ?? this.username,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
    );
  }

  @override
  List<Object?> get props => [id, username, profileImageUrl];

  @override
  String toString() => 'UserEntity(id: $id, username: $username)';
}
