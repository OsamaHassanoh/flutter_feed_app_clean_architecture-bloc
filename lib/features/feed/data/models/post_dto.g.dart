// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostDTO _$PostDTOFromJson(Map<String, dynamic> json) => PostDTO(
      id: json['id'] as String,
      user: UserDTO.fromJson(json['user'] as Map<String, dynamic>),
      imageUrl: json['image_url'] as String,
      caption: json['caption'] as String,
      likesCount: (json['likes_count'] as num).toInt(),
      commentsCount: (json['comments_count'] as num).toInt(),
      isLiked: json['is_liked'] as bool,
      createdAt: json['created_at'] as String,
    );

Map<String, dynamic> _$PostDTOToJson(PostDTO instance) => <String, dynamic>{
      'id': instance.id,
      'user': instance.user,
      'image_url': instance.imageUrl,
      'caption': instance.caption,
      'likes_count': instance.likesCount,
      'comments_count': instance.commentsCount,
      'is_liked': instance.isLiked,
      'created_at': instance.createdAt,
    };
