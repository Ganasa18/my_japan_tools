import 'package:flutter/material.dart';

class PodcastMockData {
  static final List<Map<String, dynamic>> channels = [
    {
      'jp': '日本語の森',
      'en': 'Nihongo no Mori',
      'eps': 248,
      'level': 'N5–N2',
      'tint': const Color(0xFF66BB6A),
      'subs': '1.2M'
    },
    {
      'jp': 'バイリンガールちか',
      'en': 'Bilingirl Chika',
      'eps': 412,
      'level': 'N4–N3',
      'tint': const Color(0xFFFF8A65),
      'subs': '2.8M'
    },
    {
      'jp': 'ゆるラジ',
      'en': 'Yuru Radio',
      'eps': 86,
      'level': 'N3–N2',
      'tint': const Color(0xFF9575CD),
      'subs': '320K'
    },
    {
      'jp': 'Sakura Tips',
      'en': 'Sakura Tips',
      'eps': 312,
      'level': 'N5–N4',
      'tint': const Color(0xFFF06292),
      'subs': '180K'
    },
  ];

  static final List<Map<String, dynamic>> episodes = [
    {
      'jp': '東京の桜スポット5選',
      'en': 'Top 5 sakura spots in Tokyo',
      'channel': 'Sakura Tips',
      'new': true,
      'tint': const Color(0xFFF06292)
    },
    {
      'jp': '敬語の使い方：初級編',
      'en': 'How to use Keigo: Beginner',
      'channel': 'Nihongo no Mori',
      'new': true,
      'tint': const Color(0xFF66BB6A)
    },
    {
      'jp': '日本での一人暮らし',
      'en': 'Living alone in Japan',
      'channel': 'Yuru Radio',
      'new': false,
      'tint': const Color(0xFF9575CD)
    },
    {
      'jp': 'お花見の文化について',
      'en': 'About Ohanami culture',
      'channel': 'Sakura Tips',
      'new': false,
      'tint': const Color(0xFFF06292)
    },
  ];
}
