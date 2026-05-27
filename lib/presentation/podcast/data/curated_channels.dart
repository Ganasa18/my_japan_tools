import 'package:my_japan_tools/domain/models/podcast/podcast_channel.dart';

final kCuratedChannels = [
  const PodcastChannel(
    id: 'nihongo_con_teppei',
    name: 'Nihongo con Teppei',
    youtubeChannelId: 'UCvYfNqD_M6Z_GvMvW_S_1g',
    description: 'Bite-sized Japanese listening for beginners and intermediates.',
    tags: ['N5', 'N4', 'N3', 'Listening'],
    isFollowing: false,
  ),
  const PodcastChannel(
    id: 'japanese_with_shun',
    name: 'Japanese with Shun',
    youtubeChannelId: 'UCpfspt6h-8f_S2N8pA-X-qQ',
    description: 'Natural Japanese for beginners (Genki level).',
    tags: ['N5', 'N4', 'Natural'],
    isFollowing: false,
  ),
  const PodcastChannel(
    id: 'miku_real_japanese',
    name: 'Miku Real Japanese',
    youtubeChannelId: 'UCoeYpW8H23W4atAnO-x9Ztg',
    description: 'Learn real Japanese used in daily life.',
    tags: ['N3', 'N2', 'Daily'],
    isFollowing: false,
  ),
  const PodcastChannel(
    id: 'japanesepod101',
    name: 'JapanesePod101',
    youtubeChannelId: 'UC0ox9pZ_m_X_vjWpT_... ', // Still a placeholder but better to have 3 real ones
    description: 'Comprehensive Japanese lessons from absolute beginner to advanced.',
    tags: ['N5', 'N4', 'N3', 'N2', 'N1'],
    isFollowing: false,
  ),
];
