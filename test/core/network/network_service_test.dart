import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_feed_app/core/error/exceptions.dart';
import 'package:flutter_feed_app/core/network/network_service.dart';

class MockDio extends Mock implements Dio {}

void main() {
  late NetworkService networkService;
  late MockDio mockDio;

  setUpAll(() {
    registerFallbackValue(RequestOptions());
  });

  setUp(() {
    mockDio = MockDio();
    networkService = NetworkService(dio: mockDio);
  });

  group('GET requests', () {
    test('returns response on successful GET request', () async {
      final expectedResponse = Response(
        requestOptions: RequestOptions(),
        statusCode: 200,
        data: {'key': 'value'},
      );

      when(() => mockDio.get(
            any(),
            queryParameters: any(named: 'queryParameters'),
            options: any(named: 'options'),
          )).thenAnswer((_) async => expectedResponse);

      final result = await networkService.get('/test');

      expect(result.statusCode, 200);
      expect(result.data, {'key': 'value'});
      verify(() => mockDio.get(
            '/test',
            queryParameters: any(named: 'queryParameters'),
            options: any(named: 'options'),
          )).called(1);
    });

    test('retries on server error (5xx) and eventually succeeds', () async {
      int callCount = 0;

      when(() => mockDio.get(
            any(),
            queryParameters: any(named: 'queryParameters'),
            options: any(named: 'options'),
          )).thenAnswer((_) async {
        callCount++;
        if (callCount < 3) {
          throw DioException(
            type: DioExceptionType.badResponse,
            requestOptions: RequestOptions(),
            response: Response(
              requestOptions: RequestOptions(),
              statusCode: 500,
            ),
          );
        }
        return Response(
          requestOptions: RequestOptions(),
          statusCode: 200,
          data: {'success': true},
        );
      });

      final result = await networkService.get('/test');

      expect(result.statusCode, 200);
      expect(result.data, {'success': true});
      verify(() => mockDio.get(
            '/test',
            queryParameters: any(named: 'queryParameters'),
            options: any(named: 'options'),
          )).called(3);
    });

    test('throws ServerException after max retries on 5xx', () async {
      when(() => mockDio.get(
            any(),
            queryParameters: any(named: 'queryParameters'),
            options: any(named: 'options'),
          )).thenThrow(DioException(
        type: DioExceptionType.badResponse,
        requestOptions: RequestOptions(),
        response: Response(
          requestOptions: RequestOptions(),
          statusCode: 500,
        ),
      ));

      expect(
        () => networkService.get('/test'),
        throwsA(isA<ServerException>()),
      );

      verify(() => mockDio.get(
            '/test',
            queryParameters: any(named: 'queryParameters'),
            options: any(named: 'options'),
          )).called(3);
    });

    test('does not retry on 4xx errors (thrown immediately)', () async {
      when(() => mockDio.get(
            any(),
            queryParameters: any(named: 'queryParameters'),
            options: any(named: 'options'),
          )).thenThrow(DioException(
        type: DioExceptionType.badResponse,
        requestOptions: RequestOptions(),
        response: Response(
          requestOptions: RequestOptions(),
          statusCode: 404,
        ),
      ));

      expect(
        () => networkService.get('/test'),
        throwsA(isA<ServerException>()),
      );

      verify(() => mockDio.get(
            '/test',
            queryParameters: any(named: 'queryParameters'),
            options: any(named: 'options'),
          )).called(1);
    });
  });

  group('POST requests', () {
    test('returns response on successful POST request', () async {
      final expectedResponse = Response(
        requestOptions: RequestOptions(),
        statusCode: 200,
        data: {'id': 1, 'created': true},
      );

      when(() => mockDio.post(
            any(),
            data: any(named: 'data'),
            queryParameters: any(named: 'queryParameters'),
            options: any(named: 'options'),
          )).thenAnswer((_) async => expectedResponse);

      final result = await networkService.post('/test', data: {'name': 'test'});

      expect(result.statusCode, 200);
      expect(result.data, {'id': 1, 'created': true});
      verify(() => mockDio.post(
            '/test',
            data: any(named: 'data'),
            queryParameters: any(named: 'queryParameters'),
            options: any(named: 'options'),
          )).called(1);
    });

    test('does NOT retry on server error (throws immediately on first failure)',
        () async {
      when(() => mockDio.post(
            any(),
            data: any(named: 'data'),
            queryParameters: any(named: 'queryParameters'),
            options: any(named: 'options'),
          )).thenThrow(DioException(
        type: DioExceptionType.badResponse,
        requestOptions: RequestOptions(),
        response: Response(
          requestOptions: RequestOptions(),
          statusCode: 500,
        ),
      ));

      expect(
        () => networkService.post('/test', data: {'name': 'test'}),
        throwsA(isA<ServerException>()),
      );

      verify(() => mockDio.post(
            '/test',
            data: any(named: 'data'),
            queryParameters: any(named: 'queryParameters'),
            options: any(named: 'options'),
          )).called(1);
    });
  });

  group('error handling', () {
    test('connection timeout returns NetworkException', () async {
      when(() => mockDio.get(
            any(),
            queryParameters: any(named: 'queryParameters'),
            options: any(named: 'options'),
          )).thenThrow(DioException(
        type: DioExceptionType.connectionTimeout,
        requestOptions: RequestOptions(),
      ));

      expect(
        () => networkService.get('/test'),
        throwsA(isA<NetworkException>().having(
          (e) => e.message,
          'message',
          'Connection timeout',
        )),
      );
    });

    test('connection error returns NetworkException', () async {
      when(() => mockDio.get(
            any(),
            queryParameters: any(named: 'queryParameters'),
            options: any(named: 'options'),
          )).thenThrow(DioException(
        type: DioExceptionType.connectionError,
        requestOptions: RequestOptions(),
      ));

      expect(
        () => networkService.get('/test'),
        throwsA(isA<NetworkException>().having(
          (e) => e.message,
          'message',
          'No internet connection',
        )),
      );
    });

    test('bad response with Map data extracts message', () async {
      when(() => mockDio.get(
            any(),
            queryParameters: any(named: 'queryParameters'),
            options: any(named: 'options'),
          )).thenThrow(DioException(
        type: DioExceptionType.badResponse,
        requestOptions: RequestOptions(),
        response: Response(
          requestOptions: RequestOptions(),
          statusCode: 422,
          data: {'message': 'Validation failed'},
        ),
      ));

      expect(
        () => networkService.get('/test'),
        throwsA(isA<ServerException>().having(
          (e) => e.message,
          'message',
          'Validation failed',
        )),
      );
    });

    test('bad response with non-Map data uses default message', () async {
      when(() => mockDio.get(
            any(),
            queryParameters: any(named: 'queryParameters'),
            options: any(named: 'options'),
          )).thenThrow(DioException(
        type: DioExceptionType.badResponse,
        requestOptions: RequestOptions(),
        response: Response(
          requestOptions: RequestOptions(),
          statusCode: 422,
          data: 'Something went wrong',
        ),
      ));

      expect(
        () => networkService.get('/test'),
        throwsA(isA<ServerException>().having(
          (e) => e.message,
          'message',
          'Server error',
        )),
      );
    });

    test('send timeout returns NetworkException', () async {
      when(() => mockDio.get(
            any(),
            queryParameters: any(named: 'queryParameters'),
            options: any(named: 'options'),
          )).thenThrow(DioException(
        type: DioExceptionType.sendTimeout,
        requestOptions: RequestOptions(),
      ));

      expect(
        () => networkService.get('/test'),
        throwsA(isA<NetworkException>().having(
          (e) => e.message,
          'message',
          'Connection timeout',
        )),
      );
    });

    test('receive timeout returns NetworkException', () async {
      when(() => mockDio.get(
            any(),
            queryParameters: any(named: 'queryParameters'),
            options: any(named: 'options'),
          )).thenThrow(DioException(
        type: DioExceptionType.receiveTimeout,
        requestOptions: RequestOptions(),
      ));

      expect(
        () => networkService.get('/test'),
        throwsA(isA<NetworkException>().having(
          (e) => e.message,
          'message',
          'Connection timeout',
        )),
      );
    });

    test('bad certificate returns NetworkException', () async {
      when(() => mockDio.get(
            any(),
            queryParameters: any(named: 'queryParameters'),
            options: any(named: 'options'),
          )).thenThrow(DioException(
        type: DioExceptionType.badCertificate,
        requestOptions: RequestOptions(),
      ));

      expect(
        () => networkService.get('/test'),
        throwsA(isA<NetworkException>().having(
          (e) => e.message,
          'message',
          'SSL Certificate error',
        )),
      );
    });

    test('cancel returns ServerException', () async {
      when(() => mockDio.get(
            any(),
            queryParameters: any(named: 'queryParameters'),
            options: any(named: 'options'),
          )).thenThrow(DioException(
        type: DioExceptionType.cancel,
        requestOptions: RequestOptions(),
      ));

      expect(
        () => networkService.get('/test'),
        throwsA(isA<ServerException>().having(
          (e) => e.message,
          'message',
          'Request cancelled',
        )),
      );
    });

    test('non-2xx response from processResponse throws ServerException',
        () async {
      when(() => mockDio.get(
            any(),
            queryParameters: any(named: 'queryParameters'),
            options: any(named: 'options'),
          )).thenAnswer((_) async => Response(
            requestOptions: RequestOptions(),
            statusCode: 301,
            data: 'redirect',
          ));

      expect(
        () => networkService.get('/test'),
        throwsA(isA<ServerException>().having(
          (e) => e.statusCode,
          'statusCode',
          301,
        )),
      );
    });
  });
}
