import 'package:auto_route/auto_route.dart';
import 'package:my_japan_tools/config/app_config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/presentation/widgets/app_card.dart';
import 'package:my_japan_tools/presentation/widgets/app_pill.dart';
import 'package:my_japan_tools/presentation/widgets/app_icon_button.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';
import 'package:my_japan_tools/presentation/manga/widgets/manga_shared_widgets.dart';
import 'package:my_japan_tools/presentation/manga/widgets/manga_download_widgets.dart';

final _downloading = <Map<String, dynamic>>[
  {'jp': '鬼滅の刃 · 第7話', 'en': 'Demon Slayer · Ch.7', 'step': 'OCR pre-bake', 'pct': 0.64, 'size': '38 MB / 60 MB', 'tint': AppColors.lavender, 'active': true},
  {'jp': 'ちはやふる · 第1話', 'en': 'Chihayafuru · Ch.1', 'step': 'Queued', 'pct': 0.0, 'size': '— / 42 MB', 'tint': AppColors.textMuted, 'active': false},
];

final _offline = <Map<String, dynamic>>[
  {'jp': 'ドラゴンボール', 'en': 'Dragon Ball', 'chs': '1–12', 'size': '284 MB', 'tint': AppColors.coral, 'pages': 456},
  {'jp': 'よつばと!', 'en': 'Yotsuba&!', 'chs': '1–3', 'size': '128 MB', 'tint': AppColors.mint, 'pages': 132},
];

@RoutePage()
class MangaDownloadsScreen extends StatelessWidget {
  const MangaDownloadsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: ListView(
                padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 24.h),
                children: [
                  const MangaStorageCard(),
                  const SectionHead(title: 'On download'),
                  const AppCard(
                    padding: EdgeInsets.zero,
                    child: Column(children: [
                      MangaDownloadSettingRow(icon: Icons.auto_awesome, label: 'Pre-bake OCR for every page', sub: 'Tap-to-translate works offline · ~5 MB extra/chapter', on: true, tint: AppColors.lavender),
                      MangaDownloadSettingRow(icon: Icons.language, label: 'Save Indonesian translation', sub: 'Pre-translate via OpenRouter once · then cached', on: true, tint: AppColors.blue),
                      MangaDownloadSettingRow(icon: Icons.brush, label: 'Embed furigana into pages', sub: 'Render ruby into bubble images for instant display', on: false, tint: AppColors.mint, isLast: true),
                    ]),
                  ),
                  SectionHead(title: 'In progress', action: '${_downloading.length} jobs'),
                  ..._downloading.map((d) => MangaDownloadJobCard(job: d)),
                  SectionHead(title: 'Available offline', action: '${_offline.length} series'),
                  ..._offline.map((m) => MangaOfflineSeriesCard(manga: m)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 8.h),
      child: Row(
        children: [
          AppIconButton(icon: Icons.arrow_back, size: AppSetting.setWidth(32), onTap: () => context.router.back()),
          SizedBox(width: AppSetting.setWidth(12)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('READ ANYWHERE', style: Style().latin(fontSize: 28.sp, color: AppColors.textMuted, fontWeight: FontWeight.w600, letterSpacing: 1)),
                Text('Downloads', style: Style().latin(fontSize: 44.sp, fontWeight: FontWeight.w700)),
              ],
            ),
          ),
          const AppPill(text: '412 MB used', color: AppColors.mint, icon: Icons.lock, iconSize: 10),
        ],
      ),
    );
  }
}
