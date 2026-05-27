import 'package:dio/dio.dart';
import 'package:my_japan_tools/core/error/exceptions.dart';
import 'package:my_japan_tools/domain/models/ai/openrouter_model.dart';

class OpenRouterDatasource {
  final Dio _dio;
  OpenRouterDatasource(this._dio);

  String _normalizeUrl(String baseUrl, String path) {
    return baseUrl.endsWith('/') ? '$baseUrl$path' : '$baseUrl/$path';
  }

  /// Port dari Rust: OpenRouterClient::generate
  Future<String> generate({
    required String apiKey,
    required String baseUrl,    // "https://openrouter.ai/api/v1"
    required String model,
    required String system,
    required String user,
    int maxTokens = 2048,
    double temperature = 0.7,
  }) async {
    if (apiKey.isEmpty) {
      throw const AIException('Missing API key for OpenRouter');
    }

    try {
      final response = await _dio.post(
        _normalizeUrl(baseUrl, 'chat/completions'),
        options: Options(
          headers: {
            'Authorization': 'Bearer $apiKey',
            'Content-Type': 'application/json',
          },
        ),
        data: {
          'model': model,
          'messages': [
            {'role': 'system', 'content': system},
            {'role': 'user', 'content': user},
          ],
          'max_tokens': maxTokens,
          'temperature': temperature,
        },
      );

      final content = response.data['choices']?[0]?['message']?['content'];
      if (content is! String) {
        throw AIException(
          "Invalid response format: 'choices[0].message.content' not found. "
          'Full response: ${response.data}',
        );
      }
      return content;
    } on DioException catch (e) {
      throw AIException('OpenRouter Error: ${e.message} (${e.response?.statusCode})');
    } catch (e) {
      throw AIException('Unexpected Error: $e');
    }
  }

  /// Port dari Rust: OpenRouterClient::list_models
  Future<List<OpenRouterModel>> listModels({
    required String apiKey,
    required String baseUrl,
  }) async {
    try {
      final response = await _dio.get(
        _normalizeUrl(baseUrl, 'models'),
        options: Options(headers: {'Authorization': 'Bearer $apiKey'}),
      );

      final data = response.data['data'];
      if (data is! List) {
        throw const AIException('Invalid response format: missing data array');
      }
      return data
          .whereType<Map<String, dynamic>>()
          .map(OpenRouterModel.fromJson)
          .toList();
    } on DioException catch (e) {
      throw AIException('Failed to list models: ${e.message}');
    } catch (e) {
      throw AIException('Unexpected Error: $e');
    }
  }
}
