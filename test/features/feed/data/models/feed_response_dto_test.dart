import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_feed_app/features/feed/data/models/feed_response_dto.dart';

void main() {
  group('FeedResponseDTO', () {
    test('fromJson parses valid response with sections', () {
      final json = {
        'data': [
          {
            'id': 's1',
            'title': 'Discover',
            'posts': [
              {
                'id': 'p1',
                'user': {
                  'id': 'u1',
                  'username': 'user1',
                  'profile_image_url': 'https://example.com/avatar.jpg',
                },
                'image_url': 'https://example.com/image.jpg',
                'caption': 'Hello',
                'likes_count': 10,
                'comments_count': 2,
                'is_liked': false,
                'created_at': '2024-01-01T00:00:00Z',
              },
            ],
          },
        ],
      };

      final dto = FeedResponseDTO.fromJson(json);

      expect(dto.data.length, 1);
      expect(dto.data[0].id, 's1');
      expect(dto.data[0].title, 'Discover');
      expect(dto.data[0].posts.length, 1);
      expect(dto.data[0].posts[0].id, 'p1');
    });

    test('fromJson parses empty data array', () {
      final json = {'data': <Map<String, dynamic>>[]};
      final dto = FeedResponseDTO.fromJson(json);
      expect(dto.data, isEmpty);
    });

    test('toJson produces correct structure', () {
      final json = {
        'data': [
          {
            'id': 's1',
            'title': 'Trending',
            'posts': <Map<String, dynamic>>[],
          },
        ],
      };

      final dto = FeedResponseDTO.fromJson(json);
      final output = dto.toJson();

      expect(output['data'], isList);
      expect((output['data'] as List).length, 1);
    });
  });
}
