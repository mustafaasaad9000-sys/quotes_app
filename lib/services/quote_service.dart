import 'package:dio/dio.dart';

import '../models/quote.dart';

class ApiException implements Exception {
  const ApiException(this.message);

  final String message;
}

class QuoteService {
  QuoteService(this._dio);

  final Dio _dio;

  Future<List<Quote>> fetchQuotes({required int skip, int limit = 10}) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/quotes',
        queryParameters: {'limit': limit, 'skip': skip},
      );
      final list = response.data!['quotes'] as List<dynamic>;
      return list
          .map((item) => Quote.fromJson(item as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw ApiException(_messageFor(e));
    }
  }

  String _messageFor(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionError:
        return 'No internet connection. Please check your network.';
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return 'The request timed out. Please try again.';
      case DioExceptionType.badResponse:
        return 'Server error (${e.response?.statusCode}). Try again later.';
      default:
        return 'Something went wrong. Please try again.';
    }
  }
}
