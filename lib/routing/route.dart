import 'package:auto_route/auto_route.dart';
import 'package:my_japan_tools/routing/route.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Screen|Page,Route')
class AppRouter extends RootStackRouter {
  @override
  RouteType get defaultRouteType => const RouteType.cupertino();

  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: SplashRoute.page, initial: true),
    AutoRoute(
      page: MainRoute.page,
      children: [
        AutoRoute(page: HomeRoute.page),
        AutoRoute(page: VideoLibraryRoute.page),
        AutoRoute(page: QuizGeneratorRoute.page),
        AutoRoute(page: MangaLibraryRoute.page),
        AutoRoute(page: PodcastLibraryRoute.page),
      ],
    ),
    AutoRoute(page: SettingsRoute.page),
    AutoRoute(page: MangaDexBrowseRoute.page),
    AutoRoute(page: MangaDownloadsRoute.page),
    AutoRoute(page: MangaReaderRoute.page),
    AutoRoute(page: VideoPlayerRoute.page),
    AutoRoute(page: VideoSubtitleSourceRoute.page),
    AutoRoute(page: VideoReviewRoute.page),
    AutoRoute(page: FlashcardRoute.page),
    AutoRoute(page: FlashcardSetupRoute.page),
    AutoRoute(page: QuizRoute.page),
    AutoRoute(page: ProviderSettingsRoute.page),
    AutoRoute(page: LocalModelSettingsRoute.page),
    AutoRoute(page: LocalDictionaryRoute.page),
    AutoRoute(page: DictionaryDetailRoute.page),
    AutoRoute(page: SpeakingPracticeRoute.page),
    AutoRoute(page: SenseiTopicsRoute.page),
    AutoRoute(page: SenseiChatRoute.page),
    AutoRoute(page: SenseiVoiceRoute.page),
    AutoRoute(page: PodcastChannelDetailRoute.page),
    AutoRoute(page: PodcastDetailRoute.page),
    AutoRoute(page: PodcastEpisodeDetailRoute.page),
    AutoRoute(page: ShadowingPlayerRoute.page),
    AutoRoute(page: PodcastDownloadsRoute.page),
    AutoRoute(page: RememorizeListRoute.page),
  ];
  @override
  List<AutoRouteGuard> get guards => [];
}
