// Data Layer - DTO

import 'package:json_annotation/json_annotation.dart';
import 'post_dto.dart';
import '../../domain/entities/feed_section_entity.dart';

part 'feed_section_dto.g.dart';

@JsonSerializable()
class FeedSectionDTO {
  final String id;
  final String title;
  final List<PostDTO> posts;

  const FeedSectionDTO({
    required this.id,
    required this.title,
    required this.posts,
  });

  factory FeedSectionDTO.fromJson(Map<String, dynamic> json) =>
      _$FeedSectionDTOFromJson(json);

  Map<String, dynamic> toJson() => _$FeedSectionDTOToJson(this);

  /// Convert DTO to Entity (Domain Model)
  FeedSectionEntity toEntity() {
    return FeedSectionEntity(
      id: id,
      title: title,
      posts: posts.map((dto) => dto.toEntity()).toList(),
    );
  }
}
