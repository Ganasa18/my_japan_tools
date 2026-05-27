import 'package:equatable/equatable.dart';

class SubtitleCue extends Equatable {
  final Duration start;
  final Duration end;
  final String text;

  const SubtitleCue({
    required this.start,
    required this.end,
    required this.text,
  });

  @override
  List<Object?> get props => [start, end, text];
}
