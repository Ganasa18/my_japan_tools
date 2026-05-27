abstract class TtsRepository {
  Future<void> speak(String text, {String voice = 'ja-JP', bool smooth = false});
  Future<void> stop();
  Future<bool> isModelReady();   // for on-device models like Kokoro
  Future<void> downloadModel();  // for on-device models like Kokoro
}
