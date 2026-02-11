// Data Layer - DTO

import 'package:json_annotation/json_annotation.dart';
import 'user_dto.dart';
import '../../../../core/error/exceptions.dart';
import '../../domain/entities/post_entity.dart';

part 'post_dto.g.dart';

@JsonSerializable()
class PostDTO {
  final String id;
  final UserDTO user;

  @JsonKey(name: 'image_url')
  final String imageUrl;

  final String caption;

  @JsonKey(name: 'likes_count')
  final int likesCount;

  @JsonKey(name: 'comments_count')
  final int commentsCount;

  @JsonKey(name: 'is_liked')
  final bool isLiked;

  @JsonKey(name: 'created_at')
  final String createdAt;

  const PostDTO({
    required this.id,
    required this.user,
    required this.imageUrl,
    required this.caption,
    required this.likesCount,
    required this.commentsCount,
    required this.isLiked,
    required this.createdAt,
  });

  factory PostDTO.fromJson(Map<String, dynamic> json) =>
      _$PostDTOFromJson(json);

  Map<String, dynamic> toJson() => _$PostDTOToJson(this);

  /// Convert DTO to Entity with type-safe transformations
  PostEntity toEntity() {
    final parsedDate = DateTime.tryParse(createdAt);
    if (parsedDate == null) {
      throw ServerException(
        message: 'Invalid date format: $createdAt',
      );
    }

    return PostEntity(
      id: id,
      user: user.toEntity(),
      imageUrl: imageUrl,
      caption: caption,
      likesCount: likesCount < 0 ? 0 : likesCount,
      commentsCount: commentsCount < 0 ? 0 : commentsCount,
      isLiked: isLiked,
      createdAt: parsedDate,
    );
  }
}
