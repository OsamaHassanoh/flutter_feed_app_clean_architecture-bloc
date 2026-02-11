// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'feed_section_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FeedSectionDTO _$FeedSectionDTOFromJson(Map<String, dynamic> json) =>
    FeedSectionDTO(
      id: json['id'] as String,
      title: json['title'] as String,
      posts: (json['posts'] as List<dynamic>)
          .map((e) => PostDTO.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$FeedSectionDTOToJson(FeedSectionDTO instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'posts': instance.posts,
    };
