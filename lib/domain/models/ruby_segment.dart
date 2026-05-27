import 'package:equatable/equatable.dart';

class RubySegment extends Equatable {
  final String surface;
  final String? reading; // Hiragana reading

  const RubySegment({
    required this.surface,
    this.reading,
  });

  @override
  List<Object?> get props => [surface, reading];
}
