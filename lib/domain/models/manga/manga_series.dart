import 'package:freezed_annotation/freezed_annotation.dart';

part 'manga_series.freezed.dart';
part 'manga_series.g.dart';

@freezed
abstract class MangaSeries with _$MangaSeries {
  const factory MangaSeries({
    required String id,
    required String title,
    String? altTitle,
    String? description,
    String? coverUrl,
    @Default([]) List<String> tags,
    @Default([]) List<String> availableLanguages,
    @Default('ja') String originalLanguage,
    String? status,
    DateTime? lastUpdated,
    @Default(false) bool isFavorite,
  }) = _MangaSeries;

  factory MangaSeries.fromJson(Map<String, dynamic> json) => _$MangaSeriesFromJson(json);
}
