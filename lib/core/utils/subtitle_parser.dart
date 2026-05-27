import 'package:my_japan_tools/domain/models/subtitle_cue.dart';

class SubtitleParser {
  static List<SubtitleCue> parse(String content) {
    if (content.contains('Dialogue:') || 
        content.contains('ダイアログ:') || 
        content.contains('セリフ:') || 
        content.contains('会話:')) {
      return _parseAss(content);
    } else {
      return _parseSrt(content);
    }
  }

  static List<SubtitleCue> _parseSrt(String content) {
    final List<SubtitleCue> cues = [];
    final blocks = content.trim().split(RegExp(r'\n\s*\n'));
    
    for (var block in blocks) {
      final lines = block.split('\n');
      if (lines.length >= 3) {
        final times = lines[1].split(' --> ');
        if (times.length == 2) {
          final start = _parseSrtTime(times[0]);
          final end = _parseSrtTime(times[1]);
          final text = lines.sublist(2).join('\n').trim();
          cues.add(SubtitleCue(start: start, end: end, text: text));
        }
      }
    }
    return cues;
  }

  static List<SubtitleCue> _parseAss(String content) {
    final List<SubtitleCue> cues = [];
    final lines = content.split('\n');
    
    // Regex for Dialogue: Layer, Start, End, Style, Name, MarginL, MarginR, MarginV, Effect, Text
    // Note: User provided Japanese labels like ダイアログ: (Dialogue), セリフ: (Line/Dialogue), 会話: (Conversation)
    final assRegex = RegExp(r'^(?:Dialogue|ダイアログ|セリフ|会話):\s*\d+,(\d+:\d+:\d+\.\d+),(\d+:\d+:\d+\.\d+),.*?,.*?,.*?,.*?,.*?,.*?,(.*)$');

    for (var line in lines) {
      final match = assRegex.firstMatch(line.trim());
      if (match != null) {
        final start = _parseAssTime(match.group(1)!);
        final end = _parseAssTime(match.group(2)!);
        var text = match.group(3)!;
        
        // Remove ASS tags like {\pos(1,2)} or {\fad(100,100)}
        text = text.replaceAll(RegExp(r'\{.*?\}'), '').trim();
        
        // Handle line breaks \N or \n
        text = text.replaceAll(r'\N', '\n').replaceAll(r'\n', '\n');

        cues.add(SubtitleCue(start: start, end: end, text: text));
      }
    }
    return cues;
  }

  static Duration _parseSrtTime(String time) {
    // 00:00:25,530
    final parts = time.replaceFirst(',', '.').split(':');
    final secondsParts = parts[2].split('.');
    
    return Duration(
      hours: int.parse(parts[0]),
      minutes: int.parse(parts[1]),
      seconds: int.parse(secondsParts[0]),
      milliseconds: int.parse(secondsParts[1]),
    );
  }

  static Duration _parseAssTime(String time) {
    // 0:00:25.53
    final parts = time.split(':');
    final secondsParts = parts[2].split('.');
    
    return Duration(
      hours: int.parse(parts[0]),
      minutes: int.parse(parts[1]),
      seconds: int.parse(secondsParts[0]),
      milliseconds: (double.parse('0.${secondsParts[1]}') * 1000).toInt(),
    );
  }
}
