import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_feed_app/core/error/exceptions.dart';
import 'package:flutter_feed_app/features/feed/data/models/post_dto.dart';
import 'package:flutter_feed_app/features/feed/data/models/user_dto.dart';

void main() {
  group('PostDTO', () {
    const userDto = UserDTO(
      id: 'u1',
      username: 'testuser',
      profileImageUrl: 'https://example.com/avatar.jpg',
    );

    const postDto = PostDTO(
      id: 'p1',
      user: userDto,
      imageUrl: 'https://example.com/image.jpg',
      caption: 'Test caption',
      likesCount: 42,
      commentsCount: 7,
      isLiked: true,
      createdAt: '2024-02-11T10:30:00Z',
    );

    test('toEntity converts correctly', () {
      final entity = postDto.toEntity();

      expect(entity.id, 'p1');
      expect(entity.user.id, 'u1');
      expect(entity.user.username, 'testuser');
      expect(entity.imageUrl, 'https://example.com/image.jpg');
      expect(entity.caption, 'Test caption');
      expect(entity.likesCount, 42);
      expect(entity.commentsCount, 7);
      expect(entity.isLiked, true);
      expect(entity.createdAt, DateTime.parse('2024-02-11T10:30:00Z'));
    });

    test('toEntity throws ServerException on invalid date', () {
      const badPostDto = PostDTO(
        id: 'p2',
        user: userDto,
        imageUrl: 'https://example.com/image.jpg',
        caption: 'Bad date',
        likesCount: 0,
        commentsCount: 0,
        isLiked: false,
        createdAt: 'not-a-date',
      );

      expect(() => badPostDto.toEntity(), throwsA(isA<ServerException>()));
    });

    test('fromJson parses valid JSON', () {
      final json = {
        'id': 'p1',
        'user': {
          'id': 'u1',
          'username': 'testuser',
          'profile_image_url': 'https://example.com/avatar.jpg',
        },
        'image_url': 'https://example.com/image.jpg',
        'caption': 'Test caption',
        'likes_count': 42,
        'comments_count': 7,
        'is_liked': true,
        'created_at': '2024-02-11T10:30:00Z',
      };

      final dto = PostDTO.fromJson(json);

      expect(dto.id, 'p1');
      expect(dto.user.username, 'testuser');
      expect(dto.likesCount, 42);
      expect(dto.isLiked, true);
    });

    test('toJson produces valid JSON', () {
      final json = postDto.toJson();

      expect(json['id'], 'p1');
      expect(json['image_url'], 'https://example.com/image.jpg');
      expect(json['likes_count'], 42);
      expect(json['is_liked'], true);
    });

    test('toEntity clamps negative likesCount to 0', () {
      const dto = PostDTO(
        id: 'p3',
        user: userDto,
        imageUrl: 'https://example.com/image.jpg',
        caption: 'Negative likes',
        likesCount: -5,
        commentsCount: 3,
        isLiked: false,
        createdAt: '2024-01-01T00:00:00Z',
      );

      final entity = dto.toEntity();
      expect(entity.likesCount, 0);
      expect(entity.commentsCount, 3);
    });

    test('toEntity clamps negative commentsCount to 0', () {
      const dto = PostDTO(
        id: 'p4',
        user: userDto,
        imageUrl: 'https://example.com/image.jpg',
        caption: 'Negative comments',
        likesCount: 10,
        commentsCount: -3,
        isLiked: false,
        createdAt: '2024-01-01T00:00:00Z',
      );

      final entity = dto.toEntity();
      expect(entity.likesCount, 10);
      expect(entity.commentsCount, 0);
    });
  });

  group('UserDTO', () {
    test('fromJson parses valid JSON', () {
      final json = {
        'id': 'u1',
        'username': 'testuser',
        'profile_image_url': 'https://example.com/avatar.jpg',
      };

      final dto = UserDTO.fromJson(json);

      expect(dto.id, 'u1');
      expect(dto.username, 'testuser');
      expect(dto.profileImageUrl, 'https://example.com/avatar.jpg');
    });

    test('toJson produces valid JSON', () {
      const dto = UserDTO(
        id: 'u1',
        username: 'testuser',
        profileImageUrl: 'https://example.com/avatar.jpg',
      );

      final json = dto.toJson();

      expect(json['id'], 'u1');
      expect(json['username'], 'testuser');
      expect(json['profile_image_url'], 'https://example.com/avatar.jpg');
    });

    test('toEntity converts correctly', () {
      const dto = UserDTO(
        id: 'u1',
        username: 'testuser',
        profileImageUrl: 'https://example.com/avatar.jpg',
      );

      final entity = dto.toEntity();

      expect(entity.id, 'u1');
      expect(entity.username, 'testuser');
      expect(entity.profileImageUrl, 'https://example.com/avatar.jpg');
    });
  });
}
