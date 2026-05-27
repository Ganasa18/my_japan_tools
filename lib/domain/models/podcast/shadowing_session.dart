import 'package:freezed_annotation/freezed_annotation.dart';

part 'shadowing_session.freezed.dart';
part 'shadowing_session.g.dart';

@freezed
abstract class ShadowingSession with _$ShadowingSession {
  const factory ShadowingSession({
    required String id,
    required String episodeId,
    required int sentenceIndex,
    required String recordingPath,
    @Default(0.0) double score,
    @Default([]) List<String> feedbackPills,
    String? aiFeedback,
    required String createdAt,
  }) = _ShadowingSession;

  factory ShadowingSession.fromJson(Map<String, dynamic> json) =>
      _$ShadowingSessionFromJson(json);
}
