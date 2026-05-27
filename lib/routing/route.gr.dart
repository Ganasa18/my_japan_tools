// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i31;
import 'package:collection/collection.dart' as _i37;
import 'package:flutter/material.dart' as _i32;
import 'package:my_japan_tools/domain/models/dictionary/dictionary_model.dart'
    as _i33;
import 'package:my_japan_tools/domain/models/dictionary/vocab_model.dart'
    as _i34;
import 'package:my_japan_tools/domain/models/flashcard/flashcard_mode.dart'
    as _i35;
import 'package:my_japan_tools/domain/models/podcast/podcast_channel.dart'
    as _i38;
import 'package:my_japan_tools/domain/models/podcast/podcast_episode.dart'
    as _i39;
import 'package:my_japan_tools/domain/models/quiz/quiz_model.dart' as _i40;
import 'package:my_japan_tools/presentation/dictionary/dictionary_detail_screen.dart'
    as _i1;
import 'package:my_japan_tools/presentation/dictionary/dictionary_screen.dart'
    as _i5;
import 'package:my_japan_tools/presentation/flashcard/flashcard_screen.dart'
    as _i2;
import 'package:my_japan_tools/presentation/flashcard/flashcard_setup_screen.dart'
    as _i3;
import 'package:my_japan_tools/presentation/home/home_screen.dart' as _i4;
import 'package:my_japan_tools/presentation/main/main_screen.dart' as _i7;
import 'package:my_japan_tools/presentation/manga/manga_dex_browse_screen.dart'
    as _i8;
import 'package:my_japan_tools/presentation/manga/manga_downloads_screen.dart'
    as _i9;
import 'package:my_japan_tools/presentation/manga/manga_library_screen.dart'
    as _i10;
import 'package:my_japan_tools/presentation/manga/manga_reader_screen.dart'
    as _i11;
import 'package:my_japan_tools/presentation/podcast/podcast_channel_detail_screen.dart'
    as _i12;
import 'package:my_japan_tools/presentation/podcast/podcast_detail_screen.dart'
    as _i13;
import 'package:my_japan_tools/presentation/podcast/podcast_downloads_screen.dart'
    as _i14;
import 'package:my_japan_tools/presentation/podcast/podcast_episode_detail_screen.dart'
    as _i15;
import 'package:my_japan_tools/presentation/podcast/podcast_library_screen.dart'
    as _i16;
import 'package:my_japan_tools/presentation/podcast/shadowing_player_screen.dart'
    as _i24;
import 'package:my_japan_tools/presentation/quiz/quiz_generator_screen.dart'
    as _i18;
import 'package:my_japan_tools/presentation/quiz/quiz_screen.dart' as _i19;
import 'package:my_japan_tools/presentation/quiz/speaking_practice_screen.dart'
    as _i25;
import 'package:my_japan_tools/presentation/sensei/sensei_chat_screen.dart'
    as _i20;
import 'package:my_japan_tools/presentation/sensei/sensei_topics_screen.dart'
    as _i21;
import 'package:my_japan_tools/presentation/sensei/sensei_voice_screen.dart'
    as _i22;
import 'package:my_japan_tools/presentation/settings/local_model_settings_screen.dart'
    as _i6;
import 'package:my_japan_tools/presentation/settings/provider_settings_screen.dart'
    as _i17;
import 'package:my_japan_tools/presentation/settings/settings_screen.dart'
    as _i23;
import 'package:my_japan_tools/presentation/splash/splash_screen.dart' as _i26;
import 'package:my_japan_tools/presentation/video_learning/video_library_screen.dart'
    as _i27;
import 'package:my_japan_tools/presentation/video_learning/video_player_screen.dart'
    as _i28;
import 'package:my_japan_tools/presentation/video_learning/video_review_screen.dart'
    as _i29;
import 'package:my_japan_tools/presentation/video_learning/video_subtitle_source_screen.dart'
    as _i30;
import 'package:my_japan_tools/presentation/dictionary/rememorize_list_screen.dart'
    as _i41;

/// generated route for
/// [_i1.DictionaryDetailScreen]
class DictionaryDetailRoute
    extends _i31.PageRouteInfo<DictionaryDetailRouteArgs> {
  DictionaryDetailRoute({
    _i32.Key? key,
    _i33.DictionaryEntry? kanjiEntry,
    _i34.VocabEntry? vocabEntry,
    List<_i31.PageRouteInfo>? children,
  }) : super(
         DictionaryDetailRoute.name,
         args: DictionaryDetailRouteArgs(
           key: key,
           kanjiEntry: kanjiEntry,
           vocabEntry: vocabEntry,
         ),
         initialChildren: children,
       );

  static const String name = 'DictionaryDetailRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<DictionaryDetailRouteArgs>(
        orElse: () => const DictionaryDetailRouteArgs(),
      );
      return _i1.DictionaryDetailScreen(
        key: args.key,
        kanjiEntry: args.kanjiEntry,
        vocabEntry: args.vocabEntry,
      );
    },
  );
}

class DictionaryDetailRouteArgs {
  const DictionaryDetailRouteArgs({this.key, this.kanjiEntry, this.vocabEntry});

  final _i32.Key? key;

  final _i33.DictionaryEntry? kanjiEntry;

  final _i34.VocabEntry? vocabEntry;

  @override
  String toString() {
    return 'DictionaryDetailRouteArgs{key: $key, kanjiEntry: $kanjiEntry, vocabEntry: $vocabEntry}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! DictionaryDetailRouteArgs) return false;
    return key == other.key &&
        kanjiEntry == other.kanjiEntry &&
        vocabEntry == other.vocabEntry;
  }

  @override
  int get hashCode => key.hashCode ^ kanjiEntry.hashCode ^ vocabEntry.hashCode;
}

/// generated route for
/// [_i2.FlashcardScreen]
class FlashcardRoute extends _i31.PageRouteInfo<FlashcardRouteArgs> {
  FlashcardRoute({
    _i32.Key? key,
    List<String> typeStrings = const ['hiragana'],
    List<String> levels = const ['N5'],
    int limit = 20,
    _i35.FlashcardMode mode = _i35.FlashcardMode.memorization,
    bool showFurigana = true,
    String vocabLevel = 'Semua',
    String vocabScript = 'mix',
    List<_i31.PageRouteInfo>? children,
  }) : super(
         FlashcardRoute.name,
         args: FlashcardRouteArgs(
           key: key,
           typeStrings: typeStrings,
           levels: levels,
           limit: limit,
           mode: mode,
           showFurigana: showFurigana,
           vocabLevel: vocabLevel,
           vocabScript: vocabScript,
         ),
         initialChildren: children,
       );

  static const String name = 'FlashcardRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<FlashcardRouteArgs>(
        orElse: () => const FlashcardRouteArgs(),
      );
      return _i2.FlashcardScreen(
        key: args.key,
        typeStrings: args.typeStrings,
        levels: args.levels,
        limit: args.limit,
        mode: args.mode,
        showFurigana: args.showFurigana,
        vocabLevel: args.vocabLevel,
        vocabScript: args.vocabScript,
      );
    },
  );
}

class FlashcardRouteArgs {
  const FlashcardRouteArgs({
    this.key,
    this.typeStrings = const ['hiragana'],
    this.levels = const ['N5'],
    this.limit = 20,
    this.mode = _i35.FlashcardMode.memorization,
    this.showFurigana = true,
    this.vocabLevel = 'Semua',
    this.vocabScript = 'mix',
  });

  final _i32.Key? key;

  final List<String> typeStrings;

  final List<String> levels;

  final int limit;

  final _i35.FlashcardMode mode;

  final bool showFurigana;

  final String vocabLevel;

  final String vocabScript;

  @override
  String toString() {
    return 'FlashcardRouteArgs{key: $key, typeStrings: $typeStrings, levels: $levels, limit: $limit, mode: $mode, showFurigana: $showFurigana, vocabLevel: $vocabLevel, vocabScript: $vocabScript}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! FlashcardRouteArgs) return false;
    return key == other.key &&
        const _i37.ListEquality<String>().equals(typeStrings, other.typeStrings) &&
        const _i37.ListEquality<String>().equals(levels, other.levels) &&
        limit == other.limit &&
        mode == other.mode &&
        showFurigana == other.showFurigana &&
        vocabLevel == other.vocabLevel &&
        vocabScript == other.vocabScript;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      const _i37.ListEquality<String>().hash(typeStrings) ^
      const _i37.ListEquality<String>().hash(levels) ^
      limit.hashCode ^
      mode.hashCode ^
      showFurigana.hashCode ^
      vocabLevel.hashCode ^
      vocabScript.hashCode;
}

/// generated route for
/// [_i3.FlashcardSetupScreen]
class FlashcardSetupRoute extends _i31.PageRouteInfo<void> {
  const FlashcardSetupRoute({List<_i31.PageRouteInfo>? children})
    : super(FlashcardSetupRoute.name, initialChildren: children);

  static const String name = 'FlashcardSetupRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      return const _i3.FlashcardSetupScreen();
    },
  );
}

/// generated route for
/// [_i4.HomeScreen]
class HomeRoute extends _i31.PageRouteInfo<void> {
  const HomeRoute({List<_i31.PageRouteInfo>? children})
    : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      return const _i4.HomeScreen();
    },
  );
}

/// generated route for
/// [_i5.LocalDictionaryScreen]
class LocalDictionaryRoute extends _i31.PageRouteInfo<void> {
  const LocalDictionaryRoute({List<_i31.PageRouteInfo>? children})
    : super(LocalDictionaryRoute.name, initialChildren: children);

  static const String name = 'LocalDictionaryRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      return const _i5.LocalDictionaryScreen();
    },
  );
}

/// generated route for
/// [_i6.LocalModelSettingsScreen]
class LocalModelSettingsRoute extends _i31.PageRouteInfo<void> {
  const LocalModelSettingsRoute({List<_i31.PageRouteInfo>? children})
    : super(LocalModelSettingsRoute.name, initialChildren: children);

  static const String name = 'LocalModelSettingsRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      return const _i6.LocalModelSettingsScreen();
    },
  );
}

/// generated route for
/// [_i7.MainScreen]
class MainRoute extends _i31.PageRouteInfo<void> {
  const MainRoute({List<_i31.PageRouteInfo>? children})
    : super(MainRoute.name, initialChildren: children);

  static const String name = 'MainRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      return const _i7.MainScreen();
    },
  );
}

/// generated route for
/// [_i8.MangaDexBrowseScreen]
class MangaDexBrowseRoute extends _i31.PageRouteInfo<void> {
  const MangaDexBrowseRoute({List<_i31.PageRouteInfo>? children})
    : super(MangaDexBrowseRoute.name, initialChildren: children);

  static const String name = 'MangaDexBrowseRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      return const _i8.MangaDexBrowseScreen();
    },
  );
}

/// generated route for
/// [_i9.MangaDownloadsScreen]
class MangaDownloadsRoute extends _i31.PageRouteInfo<void> {
  const MangaDownloadsRoute({List<_i31.PageRouteInfo>? children})
    : super(MangaDownloadsRoute.name, initialChildren: children);

  static const String name = 'MangaDownloadsRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      return const _i9.MangaDownloadsScreen();
    },
  );
}

/// generated route for
/// [_i10.MangaLibraryScreen]
class MangaLibraryRoute extends _i31.PageRouteInfo<void> {
  const MangaLibraryRoute({List<_i31.PageRouteInfo>? children})
    : super(MangaLibraryRoute.name, initialChildren: children);

  static const String name = 'MangaLibraryRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      return const _i10.MangaLibraryScreen();
    },
  );
}

/// generated route for
/// [_i11.MangaReaderScreen]
class MangaReaderRoute extends _i31.PageRouteInfo<MangaReaderRouteArgs> {
  MangaReaderRoute({
    _i32.Key? key,
    required String chapterId,
    List<_i31.PageRouteInfo>? children,
  }) : super(
         MangaReaderRoute.name,
         args: MangaReaderRouteArgs(key: key, chapterId: chapterId),
         initialChildren: children,
       );

  static const String name = 'MangaReaderRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<MangaReaderRouteArgs>();
      return _i11.MangaReaderScreen(key: args.key, chapterId: args.chapterId);
    },
  );
}

class MangaReaderRouteArgs {
  const MangaReaderRouteArgs({this.key, required this.chapterId});

  final _i32.Key? key;

  final String chapterId;

  @override
  String toString() {
    return 'MangaReaderRouteArgs{key: $key, chapterId: $chapterId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! MangaReaderRouteArgs) return false;
    return key == other.key && chapterId == other.chapterId;
  }

  @override
  int get hashCode => key.hashCode ^ chapterId.hashCode;
}

/// generated route for
/// [_i12.PodcastChannelDetailScreen]
class PodcastChannelDetailRoute
    extends _i31.PageRouteInfo<PodcastChannelDetailRouteArgs> {
  PodcastChannelDetailRoute({
    _i32.Key? key,
    required _i38.PodcastChannel channel,
    List<_i31.PageRouteInfo>? children,
  }) : super(
         PodcastChannelDetailRoute.name,
         args: PodcastChannelDetailRouteArgs(key: key, channel: channel),
         initialChildren: children,
       );

  static const String name = 'PodcastChannelDetailRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PodcastChannelDetailRouteArgs>();
      return _i12.PodcastChannelDetailScreen(
        key: args.key,
        channel: args.channel,
      );
    },
  );
}

class PodcastChannelDetailRouteArgs {
  const PodcastChannelDetailRouteArgs({this.key, required this.channel});

  final _i32.Key? key;

  final _i38.PodcastChannel channel;

  @override
  String toString() {
    return 'PodcastChannelDetailRouteArgs{key: $key, channel: $channel}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PodcastChannelDetailRouteArgs) return false;
    return key == other.key && channel == other.channel;
  }

  @override
  int get hashCode => key.hashCode ^ channel.hashCode;
}

/// generated route for
/// [_i13.PodcastDetailScreen]
class PodcastDetailRoute extends _i31.PageRouteInfo<PodcastDetailRouteArgs> {
  PodcastDetailRoute({
    _i32.Key? key,
    required _i39.PodcastEpisode episode,
    List<_i31.PageRouteInfo>? children,
  }) : super(
         PodcastDetailRoute.name,
         args: PodcastDetailRouteArgs(key: key, episode: episode),
         initialChildren: children,
       );

  static const String name = 'PodcastDetailRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PodcastDetailRouteArgs>();
      return _i13.PodcastDetailScreen(key: args.key, episode: args.episode);
    },
  );
}

class PodcastDetailRouteArgs {
  const PodcastDetailRouteArgs({this.key, required this.episode});

  final _i32.Key? key;

  final _i39.PodcastEpisode episode;

  @override
  String toString() {
    return 'PodcastDetailRouteArgs{key: $key, episode: $episode}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PodcastDetailRouteArgs) return false;
    return key == other.key && episode == other.episode;
  }

  @override
  int get hashCode => key.hashCode ^ episode.hashCode;
}

/// generated route for
/// [_i14.PodcastDownloadsScreen]
class PodcastDownloadsRoute extends _i31.PageRouteInfo<void> {
  const PodcastDownloadsRoute({List<_i31.PageRouteInfo>? children})
    : super(PodcastDownloadsRoute.name, initialChildren: children);

  static const String name = 'PodcastDownloadsRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      return const _i14.PodcastDownloadsScreen();
    },
  );
}

/// generated route for
/// [_i15.PodcastEpisodeDetailScreen]
class PodcastEpisodeDetailRoute
    extends _i31.PageRouteInfo<PodcastEpisodeDetailRouteArgs> {
  PodcastEpisodeDetailRoute({
    _i32.Key? key,
    required _i39.PodcastEpisode episode,
    List<_i31.PageRouteInfo>? children,
  }) : super(
         PodcastEpisodeDetailRoute.name,
         args: PodcastEpisodeDetailRouteArgs(key: key, episode: episode),
         initialChildren: children,
       );

  static const String name = 'PodcastEpisodeDetailRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PodcastEpisodeDetailRouteArgs>();
      return _i15.PodcastEpisodeDetailScreen(
        key: args.key,
        episode: args.episode,
      );
    },
  );
}

class PodcastEpisodeDetailRouteArgs {
  const PodcastEpisodeDetailRouteArgs({this.key, required this.episode});

  final _i32.Key? key;

  final _i39.PodcastEpisode episode;

  @override
  String toString() {
    return 'PodcastEpisodeDetailRouteArgs{key: $key, episode: $episode}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PodcastEpisodeDetailRouteArgs) return false;
    return key == other.key && episode == other.episode;
  }

  @override
  int get hashCode => key.hashCode ^ episode.hashCode;
}

/// generated route for
/// [_i16.PodcastLibraryScreen]
class PodcastLibraryRoute extends _i31.PageRouteInfo<void> {
  const PodcastLibraryRoute({List<_i31.PageRouteInfo>? children})
    : super(PodcastLibraryRoute.name, initialChildren: children);

  static const String name = 'PodcastLibraryRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      return const _i16.PodcastLibraryScreen();
    },
  );
}

/// generated route for
/// [_i17.ProviderSettingsScreen]
class ProviderSettingsRoute extends _i31.PageRouteInfo<void> {
  const ProviderSettingsRoute({List<_i31.PageRouteInfo>? children})
    : super(ProviderSettingsRoute.name, initialChildren: children);

  static const String name = 'ProviderSettingsRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      return const _i17.ProviderSettingsScreen();
    },
  );
}

/// generated route for
/// [_i18.QuizGeneratorScreen]
class QuizGeneratorRoute extends _i31.PageRouteInfo<void> {
  const QuizGeneratorRoute({List<_i31.PageRouteInfo>? children})
    : super(QuizGeneratorRoute.name, initialChildren: children);

  static const String name = 'QuizGeneratorRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      return const _i18.QuizGeneratorScreen();
    },
  );
}

/// generated route for
/// [_i19.QuizScreen]
class QuizRoute extends _i31.PageRouteInfo<QuizRouteArgs> {
  QuizRoute({
    _i32.Key? key,
    required List<_i40.QuizModel> questions,
    required String category,
    List<_i31.PageRouteInfo>? children,
  }) : super(
         QuizRoute.name,
         args: QuizRouteArgs(
           key: key,
           questions: questions,
           category: category,
         ),
         initialChildren: children,
       );

  static const String name = 'QuizRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<QuizRouteArgs>();
      return _i19.QuizScreen(
        key: args.key,
        questions: args.questions,
        category: args.category,
      );
    },
  );
}

class QuizRouteArgs {
  const QuizRouteArgs({
    this.key,
    required this.questions,
    required this.category,
  });

  final _i32.Key? key;

  final List<_i40.QuizModel> questions;

  final String category;

  @override
  String toString() {
    return 'QuizRouteArgs{key: $key, questions: $questions, category: $category}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! QuizRouteArgs) return false;
    return key == other.key &&
        const _i37.ListEquality<_i40.QuizModel>().equals(
          questions,
          other.questions,
        ) &&
        category == other.category;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      const _i37.ListEquality<_i40.QuizModel>().hash(questions) ^
      category.hashCode;
}

/// generated route for
/// [_i20.SenseiChatScreen]
class SenseiChatRoute extends _i31.PageRouteInfo<SenseiChatRouteArgs> {
  SenseiChatRoute({
    _i32.Key? key,
    required String scenario,
    required String level,
    List<_i31.PageRouteInfo>? children,
  }) : super(
         SenseiChatRoute.name,
         args: SenseiChatRouteArgs(key: key, scenario: scenario, level: level),
         rawPathParams: {'scenario': scenario, 'level': level},
         initialChildren: children,
       );

  static const String name = 'SenseiChatRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<SenseiChatRouteArgs>(
        orElse: () => SenseiChatRouteArgs(
          scenario: pathParams.getString('scenario'),
          level: pathParams.getString('level'),
        ),
      );
      return _i20.SenseiChatScreen(
        key: args.key,
        scenario: args.scenario,
        level: args.level,
      );
    },
  );
}

class SenseiChatRouteArgs {
  const SenseiChatRouteArgs({
    this.key,
    required this.scenario,
    required this.level,
  });

  final _i32.Key? key;

  final String scenario;

  final String level;

  @override
  String toString() {
    return 'SenseiChatRouteArgs{key: $key, scenario: $scenario, level: $level}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SenseiChatRouteArgs) return false;
    return key == other.key &&
        scenario == other.scenario &&
        level == other.level;
  }

  @override
  int get hashCode => key.hashCode ^ scenario.hashCode ^ level.hashCode;
}

/// generated route for
/// [_i21.SenseiTopicsScreen]
class SenseiTopicsRoute extends _i31.PageRouteInfo<void> {
  const SenseiTopicsRoute({List<_i31.PageRouteInfo>? children})
    : super(SenseiTopicsRoute.name, initialChildren: children);

  static const String name = 'SenseiTopicsRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      return const _i21.SenseiTopicsScreen();
    },
  );
}

/// generated route for
/// [_i22.SenseiVoiceScreen]
class SenseiVoiceRoute extends _i31.PageRouteInfo<SenseiVoiceRouteArgs> {
  SenseiVoiceRoute({
    _i32.Key? key,
    required String scenario,
    required String level,
    List<_i31.PageRouteInfo>? children,
  }) : super(
         SenseiVoiceRoute.name,
         args: SenseiVoiceRouteArgs(key: key, scenario: scenario, level: level),
         rawPathParams: {'scenario': scenario, 'level': level},
         initialChildren: children,
       );

  static const String name = 'SenseiVoiceRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<SenseiVoiceRouteArgs>(
        orElse: () => SenseiVoiceRouteArgs(
          scenario: pathParams.getString('scenario'),
          level: pathParams.getString('level'),
        ),
      );
      return _i22.SenseiVoiceScreen(
        key: args.key,
        scenario: args.scenario,
        level: args.level,
      );
    },
  );
}

class SenseiVoiceRouteArgs {
  const SenseiVoiceRouteArgs({
    this.key,
    required this.scenario,
    required this.level,
  });

  final _i32.Key? key;

  final String scenario;

  final String level;

  @override
  String toString() {
    return 'SenseiVoiceRouteArgs{key: $key, scenario: $scenario, level: $level}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SenseiVoiceRouteArgs) return false;
    return key == other.key &&
        scenario == other.scenario &&
        level == other.level;
  }

  @override
  int get hashCode => key.hashCode ^ scenario.hashCode ^ level.hashCode;
}

/// generated route for
/// [_i23.SettingsScreen]
class SettingsRoute extends _i31.PageRouteInfo<void> {
  const SettingsRoute({List<_i31.PageRouteInfo>? children})
    : super(SettingsRoute.name, initialChildren: children);

  static const String name = 'SettingsRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      return const _i23.SettingsScreen();
    },
  );
}

/// generated route for
/// [_i24.ShadowingPlayerScreen]
class ShadowingPlayerRoute
    extends _i31.PageRouteInfo<ShadowingPlayerRouteArgs> {
  ShadowingPlayerRoute({
    _i32.Key? key,
    required _i39.PodcastEpisode episode,
    List<_i31.PageRouteInfo>? children,
  }) : super(
         ShadowingPlayerRoute.name,
         args: ShadowingPlayerRouteArgs(key: key, episode: episode),
         initialChildren: children,
       );

  static const String name = 'ShadowingPlayerRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ShadowingPlayerRouteArgs>();
      return _i24.ShadowingPlayerScreen(key: args.key, episode: args.episode);
    },
  );
}

class ShadowingPlayerRouteArgs {
  const ShadowingPlayerRouteArgs({this.key, required this.episode});

  final _i32.Key? key;

  final _i39.PodcastEpisode episode;

  @override
  String toString() {
    return 'ShadowingPlayerRouteArgs{key: $key, episode: $episode}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ShadowingPlayerRouteArgs) return false;
    return key == other.key && episode == other.episode;
  }

  @override
  int get hashCode => key.hashCode ^ episode.hashCode;
}

/// generated route for
/// [_i25.SpeakingPracticeScreen]
class SpeakingPracticeRoute extends _i31.PageRouteInfo<void> {
  const SpeakingPracticeRoute({List<_i31.PageRouteInfo>? children})
    : super(SpeakingPracticeRoute.name, initialChildren: children);

  static const String name = 'SpeakingPracticeRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      return const _i25.SpeakingPracticeScreen();
    },
  );
}

/// generated route for
/// [_i26.SplashScreen]
class SplashRoute extends _i31.PageRouteInfo<void> {
  const SplashRoute({List<_i31.PageRouteInfo>? children})
    : super(SplashRoute.name, initialChildren: children);

  static const String name = 'SplashRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      return const _i26.SplashScreen();
    },
  );
}

/// generated route for
/// [_i27.VideoLibraryScreen]
class VideoLibraryRoute extends _i31.PageRouteInfo<void> {
  const VideoLibraryRoute({List<_i31.PageRouteInfo>? children})
    : super(VideoLibraryRoute.name, initialChildren: children);

  static const String name = 'VideoLibraryRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      return const _i27.VideoLibraryScreen();
    },
  );
}

/// generated route for
/// [_i28.VideoPlayerScreen]
class VideoPlayerRoute extends _i31.PageRouteInfo<VideoPlayerRouteArgs> {
  VideoPlayerRoute({
    _i32.Key? key,
    String? videoPath,
    String? subtitleContent,
    Map<String, String>? translations,
    List<_i31.PageRouteInfo>? children,
  }) : super(
         VideoPlayerRoute.name,
         args: VideoPlayerRouteArgs(
           key: key,
           videoPath: videoPath,
           subtitleContent: subtitleContent,
           translations: translations,
         ),
         initialChildren: children,
       );

  static const String name = 'VideoPlayerRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<VideoPlayerRouteArgs>(
        orElse: () => const VideoPlayerRouteArgs(),
      );
      return _i28.VideoPlayerScreen(
        key: args.key,
        videoPath: args.videoPath,
        subtitleContent: args.subtitleContent,
        translations: args.translations,
      );
    },
  );
}

class VideoPlayerRouteArgs {
  const VideoPlayerRouteArgs({
    this.key,
    this.videoPath,
    this.subtitleContent,
    this.translations,
  });

  final _i32.Key? key;

  final String? videoPath;

  final String? subtitleContent;

  final Map<String, String>? translations;

  @override
  String toString() {
    return 'VideoPlayerRouteArgs{key: $key, videoPath: $videoPath, subtitleContent: $subtitleContent, translations: $translations}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! VideoPlayerRouteArgs) return false;
    return key == other.key &&
        videoPath == other.videoPath &&
        subtitleContent == other.subtitleContent &&
        const _i37.MapEquality<String, String>().equals(
          translations,
          other.translations,
        );
  }

  @override
  int get hashCode =>
      key.hashCode ^
      videoPath.hashCode ^
      subtitleContent.hashCode ^
      const _i37.MapEquality<String, String>().hash(translations);
}

/// generated route for
/// [_i29.VideoReviewScreen]
class VideoReviewRoute extends _i31.PageRouteInfo<void> {
  const VideoReviewRoute({List<_i31.PageRouteInfo>? children})
    : super(VideoReviewRoute.name, initialChildren: children);

  static const String name = 'VideoReviewRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      return const _i29.VideoReviewScreen();
    },
  );
}

/// generated route for
/// [_i30.VideoSubtitleSourceScreen]
class VideoSubtitleSourceRoute
    extends _i31.PageRouteInfo<VideoSubtitleSourceRouteArgs> {
  VideoSubtitleSourceRoute({
    _i32.Key? key,
    String? videoPath,
    List<_i31.PageRouteInfo>? children,
  }) : super(
         VideoSubtitleSourceRoute.name,
         args: VideoSubtitleSourceRouteArgs(key: key, videoPath: videoPath),
         initialChildren: children,
       );

  static const String name = 'VideoSubtitleSourceRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<VideoSubtitleSourceRouteArgs>(
        orElse: () => const VideoSubtitleSourceRouteArgs(),
      );
      return _i30.VideoSubtitleSourceScreen(
        key: args.key,
        videoPath: args.videoPath,
      );
    },
  );
}

class VideoSubtitleSourceRouteArgs {
  const VideoSubtitleSourceRouteArgs({this.key, this.videoPath});

  final _i32.Key? key;

  final String? videoPath;

  @override
  String toString() {
    return 'VideoSubtitleSourceRouteArgs{key: $key, videoPath: $videoPath}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! VideoSubtitleSourceRouteArgs) return false;
    return key == other.key && videoPath == other.videoPath;
  }

  @override
  int get hashCode => key.hashCode ^ videoPath.hashCode;
}

/// generated route for
/// [_i41.RememorizeListScreen]
class RememorizeListRoute extends _i31.PageRouteInfo<void> {
  const RememorizeListRoute({List<_i31.PageRouteInfo>? children})
    : super(RememorizeListRoute.name, initialChildren: children);

  static const String name = 'RememorizeListRoute';

  static _i31.PageInfo page = _i31.PageInfo(
    name,
    builder: (data) {
      return const _i41.RememorizeListScreen();
    },
  );
}
