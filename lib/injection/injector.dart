import 'package:get_it/get_it.dart';
import 'package:my_japan_tools/core/networks/api_client.dart';
import 'package:my_japan_tools/utils/flavor/flavor_utils.dart';
import 'package:my_japan_tools/routing/route.dart';
import 'package:my_japan_tools/infrastructure/datasource/local/asset_json_datasource.dart';
import 'package:my_japan_tools/core/services/connectivity_service.dart';
import 'package:my_japan_tools/bloc/podcast/podcast_offline_cubit.dart';
import 'package:my_japan_tools/core/database/database_helper.dart';
import 'package:my_japan_tools/infrastructure/datasource/remote/openrouter_datasource.dart';
import 'package:my_japan_tools/infrastructure/datasource/remote/gemini_datasource.dart';
import 'package:my_japan_tools/infrastructure/repositories/user/user_progress_repository.dart';
import 'package:my_japan_tools/application/user/user_progress_bloc.dart';
import 'package:my_japan_tools/domain/repositories/settings/settings_repository.dart';
import 'package:my_japan_tools/infrastructure/repositories/settings/settings_repository_impl.dart';
import 'package:my_japan_tools/domain/repositories/ai/ai_repository.dart';
import 'package:my_japan_tools/infrastructure/repositories/ai/ai_repository_impl.dart';
import 'package:my_japan_tools/domain/repositories/tts/tts_repository.dart';
import 'package:my_japan_tools/infrastructure/datasource/local/stt_local_datasource.dart';
import 'package:my_japan_tools/infrastructure/repositories/tts/smart_tts_repository.dart';
import 'package:my_japan_tools/domain/repositories/dictionary/dictionary_repository.dart';
import 'package:my_japan_tools/infrastructure/repositories/dictionary/dictionary_repository_impl.dart';
import 'package:my_japan_tools/bloc/quiz/quiz_generator_cubit.dart';
import 'package:my_japan_tools/bloc/quiz/speaking_cubit.dart';
import 'package:my_japan_tools/bloc/sensei/sensei_chat_cubit.dart';
import 'package:my_japan_tools/infrastructure/datasource/manga/mangadex_datasource.dart';
import 'package:my_japan_tools/infrastructure/datasource/manga/manga_ocr_datasource.dart';
import 'package:my_japan_tools/domain/repositories/manga/manga_repository.dart';
import 'package:my_japan_tools/infrastructure/repositories/manga/manga_repository_impl.dart';
import 'package:my_japan_tools/bloc/manga/reader/manga_reader_cubit.dart';
import 'package:my_japan_tools/bloc/manga/library/manga_browse_cubit.dart';
import 'package:my_japan_tools/bloc/manga/library/manga_library_cubit.dart';
import 'package:my_japan_tools/domain/repositories/podcast/podcast_repository.dart';
import 'package:my_japan_tools/infrastructure/repositories/podcast/podcast_repository_impl.dart';
import 'package:my_japan_tools/core/services/youtube_audio_extractor_service.dart';
import 'package:my_japan_tools/core/services/whisper_transcription_service.dart';
import 'package:my_japan_tools/core/services/furigana_alignment_service.dart';
import 'package:my_japan_tools/bloc/podcast/podcast_library_cubit.dart';
import 'package:my_japan_tools/bloc/podcast/download_cubit.dart';
import 'package:my_japan_tools/bloc/podcast/shadowing_player_cubit.dart';
import 'package:my_japan_tools/bloc/podcast/podcast_channel_cubit.dart';
import 'package:my_japan_tools/core/services/shadowing_score_service.dart';

GetIt inject = GetIt.instance;

Future<void> setupInjector() async {
  /// Route
  inject.registerSingleton<AppRouter>(AppRouter());

  /// Registering flavors
  inject.registerSingleton(FlavorUtils()..initType());

  /// Reinitialize flavor
  await flavor.initType();

  /// Core api client
  inject.registerLazySingleton(() => ApiClient());
  inject.registerLazySingleton(() => DatabaseHelper());

  /// Registering data source
  inject.registerLazySingleton(() => AssetJsonDataSource());
  inject.registerLazySingleton(() => OpenRouterDatasource(inject<ApiClient>().getDio()));
  inject.registerLazySingleton(() => GeminiDatasource(inject<ApiClient>().getDio()));

  /// Registering repositories
  inject.registerLazySingleton<SettingsRepository>(
    () => SettingsRepositoryImpl(inject<DatabaseHelper>()),
  );
  inject.registerLazySingleton<AIRepository>(
    () => AIRepositoryImpl(
      inject<OpenRouterDatasource>(),
      inject<GeminiDatasource>(),
      inject<SettingsRepository>(),
      inject<DatabaseHelper>(),
    ),
  );

  /// Audio Feature injections
  inject.registerLazySingleton<TtsRepository>(
    () => SmartTtsRepository(inject<SettingsRepository>()),
  );
  inject.registerLazySingleton(() => ConnectivityService());
  inject.registerLazySingleton(() => SttLocalDatasource());

  /// Dictionary Feature injections
  inject.registerLazySingleton<DictionaryRepository>(
    () => DictionaryRepositoryImpl(inject<AssetJsonDataSource>()),
  );

  /// Quiz & Speaking Feature
  inject.registerFactory(() => QuizGeneratorCubit(inject<AIRepository>()));
  inject.registerFactory(() => SpeakingCubit(
    inject<SttLocalDatasource>(),
    inject<DictionaryRepository>(),
    inject<TtsRepository>(),
  ));
  inject.registerFactory(() => SenseiChatCubit(
    inject<AIRepository>(),
    inject<TtsRepository>(),
    inject<SttLocalDatasource>(),
  ));

  /// User Progress Feature
  inject.registerLazySingleton(() => UserProgressRepository());
  inject.registerFactory(() => UserProgressBloc(inject<UserProgressRepository>()));

  /// Manga Feature injections
  inject.registerLazySingleton(() => MangaDexDataSource(inject<ApiClient>().getDio()));
  inject.registerLazySingleton(() => MangaOcrDataSource());
  inject.registerLazySingleton<MangaRepository>(
    () => MangaRepositoryImpl(
      inject<MangaDexDataSource>(),
      inject<MangaOcrDataSource>(),
      inject<DatabaseHelper>(),
    ),
  );

  inject.registerFactory(() => MangaReaderCubit(inject<MangaRepository>(), inject<AIRepository>()));
  inject.registerFactory(() => MangaBrowseCubit(inject<MangaRepository>()));
  inject.registerFactory(() => MangaLibraryCubit(inject<MangaRepository>()));

  /// Podcast Feature injections
  inject.registerLazySingleton<PodcastRepository>(
    () => PodcastRepositoryImpl(inject<DatabaseHelper>()),
  );
  inject.registerLazySingleton(() => YoutubeAudioExtractorService());
  inject.registerLazySingleton(() => WhisperTranscriptionService(inject<SettingsRepository>()));
  inject.registerLazySingleton(() => FuriganaAlignmentService());
  inject.registerLazySingleton(() => ShadowingScoreService());

  inject.registerFactory(() => PodcastLibraryCubit(
    inject<PodcastRepository>(),
    inject<YoutubeAudioExtractorService>(),
    inject<ConnectivityService>(),
  ));
  inject.registerLazySingleton(() => DownloadCubit(
    inject<PodcastRepository>(),
    inject<YoutubeAudioExtractorService>(),
    inject<WhisperTranscriptionService>(),
    inject<FuriganaAlignmentService>(),
  ));
  inject.registerFactory(() => ShadowingPlayerCubit(
    inject<PodcastRepository>(),
    inject<AIRepository>(),
    inject<ShadowingScoreService>(),
    inject<FuriganaAlignmentService>(),
  ));
  inject.registerFactory(() => PodcastChannelCubit(
    inject<YoutubeAudioExtractorService>(),
    inject<PodcastRepository>(),
    inject<ConnectivityService>(),
  ));
  inject.registerFactory<PodcastOfflineCubit>(() => PodcastOfflineCubit(
        inject<PodcastRepository>(),
        inject<DownloadCubit>(),
        inject<YoutubeAudioExtractorService>(),
      ));
}
