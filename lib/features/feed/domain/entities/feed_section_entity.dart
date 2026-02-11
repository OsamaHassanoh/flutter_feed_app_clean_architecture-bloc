// Domain Layer - Pure Dart Entity
// No framework dependencies

import 'package:equatable/equatable.dart';
import 'post_entity.dart';

/// Feed Section Entity
/// Represents a section of the feed with multiple posts
class FeedSectionEntity extends Equatable {
  final String id;
  final String title;
  final List<PostEntity> posts;

  FeedSectionEntity({
    required this.id,
    required this.title,
    required List<PostEntity> posts,
  }) : posts = List.unmodifiable(posts);

  FeedSectionEntity copyWith({
    String? id,
    String? title,
    List<PostEntity>? posts,
  }) {
    return FeedSectionEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      posts: posts ?? this.posts,
    );
  }

  @override
  List<Object?> get props => [id, title, posts];

  @override
  String toString() => 'FeedSectionEntity(id: $id, title: $title, posts: ${posts.length})';
}
