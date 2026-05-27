import 'package:dio/dio.dart';
import 'package:my_japan_tools/core/error/exceptions.dart';

class GeminiDatasource {
  final Dio _dio;
  GeminiDatasource(this._dio);

  Future<String> generate({
    required String apiKey,
    required String model,
    required String prompt,
  }) async {
    if (apiKey.isEmpty) {
      throw const AIException('Missing API key for Gemini');
    }

    final url = 'https://generativelanguage.googleapis.com/v1beta/models/$model:generateContent?key=$apiKey';

    try {
      final response = await _dio.post(
        url,
        data: {
          'contents': [
            {
              'parts': [
                {'text': prompt}
              ]
            }
          ]
        },
      );

      final content = response.data['candidates']?[0]?['content']?['parts']?[0]?['text'];
      if (content is! String) {
        throw AIException(
          "Invalid response format from Gemini. Full response: ${response.data}",
        );
      }
      return content;
    } on DioException catch (e) {
      throw AIException('Gemini Error: ${e.message} (${e.response?.statusCode})');
    } catch (e) {
      throw AIException('Unexpected Error: $e');
    }
  }
}
