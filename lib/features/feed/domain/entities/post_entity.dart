// Domain Layer - Pure Dart Entity

import 'package:equatable/equatable.dart';
import 'user_entity.dart';

/// Post Entity
/// Represents a single post in the feed
class PostEntity extends Equatable {
  final String id;
  final UserEntity user;
  final String imageUrl;
  final String caption;
  final int likesCount;
  final int commentsCount;
  final bool isLiked;
  final DateTime createdAt;

  const PostEntity({
    required this.id,
    required this.user,
    required this.imageUrl,
    required this.caption,
    required this.likesCount,
    required this.commentsCount,
    required this.isLiked,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
        id,
        user,
        imageUrl,
        caption,
        likesCount,
        commentsCount,
        isLiked,
        createdAt,
      ];

  PostEntity copyWith({
    String? id,
    UserEntity? user,
    String? imageUrl,
    String? caption,
    int? likesCount,
    int? commentsCount,
    bool? isLiked,
    DateTime? createdAt,
  }) {
    return PostEntity(
      id: id ?? this.id,
      user: user ?? this.user,
      imageUrl: imageUrl ?? this.imageUrl,
      caption: caption ?? this.caption,
      likesCount: likesCount ?? this.likesCount,
      commentsCount: commentsCount ?? this.commentsCount,
      isLiked: isLiked ?? this.isLiked,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
