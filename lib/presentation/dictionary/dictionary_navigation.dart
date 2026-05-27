import 'package:my_japan_tools/domain/models/dictionary/dictionary_model.dart';
import 'package:my_japan_tools/domain/models/dictionary/vocab_model.dart';

/// Holds the active navigation list so DictionaryDetailScreen can render
/// prev / next controls without needing list params in the route.
///
/// The calling screen sets the list + index before pushing the route;
/// the detail screen consumes (reads + clears) it in initState.
class DictionaryNavigation {
  DictionaryNavigation._();

  static List<DictionaryEntry>? _kanjiList;
  static int _kanjiIndex = 0;

  static List<VocabEntry>? _vocabList;
  static int _vocabIndex = 0;

  static void setKanji(List<DictionaryEntry> list, int index) {
    _kanjiList = list;
    _kanjiIndex = index;
    _vocabList = null;
  }

  static void setVocab(List<VocabEntry> list, int index) {
    _vocabList = list;
    _vocabIndex = index;
    _kanjiList = null;
  }

  static List<DictionaryEntry>? get kanjiList => _kanjiList;
  static int get kanjiIndex => _kanjiIndex;
  static List<VocabEntry>? get vocabList => _vocabList;
  static int get vocabIndex => _vocabIndex;

  static void consume() {
    _kanjiList = null;
    _vocabList = null;
  }
}
