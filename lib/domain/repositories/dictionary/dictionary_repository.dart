import 'package:my_japan_tools/domain/models/dictionary/dictionary_model.dart';
import 'package:my_japan_tools/domain/models/dictionary/vocab_model.dart';

abstract class DictionaryRepository {
  Future<List<DictionaryEntry>> getEntries({String? level});
  Future<List<DictionaryEntry>> searchEntries(String query);
  
  Future<List<VocabEntry>> getVocabularies({String? category});
  Future<List<VocabEntry>> searchVocabularies(String query);

  Future<void> toggleFavorite(String kanji);
  Future<List<DictionaryEntry>> getFavorites();
}
