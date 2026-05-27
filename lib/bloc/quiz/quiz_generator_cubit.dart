// lib/bloc/quiz/quiz_generator_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_japan_tools/bloc/quiz/quiz_generator_state.dart';
import 'package:my_japan_tools/domain/repositories/ai/ai_repository.dart';

// ------------------------------------------------------------------
// Topic keys match the TS version exactly
// ------------------------------------------------------------------
const _topicLabels = <String, String>{
  'listening': "tipe 'listening' (audioPrompt wajib, 4 opsi pilihan terjemahan)",
  'matching': "tipe 'matching' (wajib field pairs, 4-5 pasangan JP↔ID)",
  'hiragana': "hiragana (kana_to_romaji atau multiple_choice, konten HANYA hiragana)",
  'katakana': "katakana (kana_to_romaji atau multiple_choice, konten HANYA katakana)",
  'kanji': "kanji (multiple_choice/fill_blank/drawing, fokus arti + cara baca onyomi/kunyomi)",
  'kosakata': "kosakata (multiple_choice/fill_blank/translation, fokus arti + penggunaan kata)",
  'bunpou': "grammar/bunpou (partikel は/が/を/に/で/へ/と/も, bentuk kata kerja, pola kalimat)",
  'kaiwa': "percakapan/kaiwa (frasa sehari-hari, respons situasi, translation kalimat pendek)",
};

String _buildTopicInstruction(List<String> topics) {
  if (topics.isEmpty || topics.contains('all')) {
    return "Buat soal VARIATIF — mix semua tipe soal sesuai level.";
  }
  final selected = topics.where((t) => _topicLabels.containsKey(t)).toList();
  if (selected.isEmpty) return "Buat soal variatif.";
  if (selected.length == 1) {
    return "PAKSA: Semua soal HANYA dari kategori ${_topicLabels[selected[0]]}. "
        "Tidak ada tipe/topik lain.";
  }
  final list = selected.map((t) => _topicLabels[t]).join("; ATAU ");
  return "PAKSA: Hanya buat soal dari kategori berikut — $list. Bagi rata antar kategori.";
}

// ------------------------------------------------------------------
// Params
// ------------------------------------------------------------------
class QuizGenerateParams {
  final List<String> topics;    // ["all"] | ["listening","matching"] | etc.
  final Set<String> modes;      // {"multiple_choice","listening","drawing"} etc.
  final String level;           // "N5" | "N4" | "N3"
  final int count;

  const QuizGenerateParams({
    this.topics = const ['all'],
    this.modes = const {'multiple_choice'},
    this.level = 'N5',
    this.count = 10,
  });
}

// ------------------------------------------------------------------
// Cubit
// ------------------------------------------------------------------
class QuizGeneratorCubit extends Cubit<QuizGeneratorState> {
  final AIRepository _aiRepository;

  QuizGeneratorCubit(this._aiRepository) : super(const QuizGeneratorState.idle());

  Future<void> generate(QuizGenerateParams params) async {
    emit(const QuizGeneratorState.generating());

    try {
      final topicInstruction = _buildTopicInstruction(params.topics);
      final seed = DateTime.now().millisecondsSinceEpoch.toRadixString(36).toUpperCase();

      final questions = await _aiRepository.generateQuestions(
        level: params.level,
        count: params.count,
        topicInstruction: topicInstruction,
        modes: params.modes,
        seed: seed,
      );

      emit(QuizGeneratorState.success(
        questions: questions,
        level: params.level,
      ));
    } catch (e) {
      emit(QuizGeneratorState.failure(message: e.toString()));
    }
  }

  void reset() => emit(const QuizGeneratorState.idle());
}
