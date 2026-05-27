import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/bloc/manga/library/manga_library_cubit.dart';
import 'package:my_japan_tools/config/app_config.dart';
import 'package:my_japan_tools/injection/injector.dart';
import 'package:my_japan_tools/presentation/widgets/app_icon_button.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';
import 'package:my_japan_tools/presentation/manga/widgets/manga_library_tab.dart';
import 'package:my_japan_tools/presentation/manga/widgets/manga_browse_tab.dart';

@RoutePage()
class MangaLibraryScreen extends StatefulWidget {
  const MangaLibraryScreen({super.key});

  @override
  State<MangaLibraryScreen> createState() => _MangaLibraryScreenState();
}

class _MangaLibraryScreenState extends State<MangaLibraryScreen> {
  String _tab = 'library';

  final List<Map<String, dynamic>> _sources = [
    {
      'id': 'mangadex',
      'name': 'MangaDex',
      'by': 'REST API · api.mangadex.org',
      'count': '70K+ series',
      'legal': 'Free · multi-lang',
      'tint': AppColors.coral,
      'badge': 'Primary',
    },
    // {
    //   'id': 'mangaplus',
    //   'name': 'MangaPlus',
    //   'by': 'by Shueisha',
    //   'count': '180+ series',
    //   'legal': 'Official · free',
    //   'tint': AppColors.lavender,
    //   'badge': null,
    // },
    // {
    //   'id': 'import',
    //   'name': 'Import file',
    //   'by': 'CBZ / CBR / PDF',
    //   'count': 'Your library',
    //   'legal': 'Local · safest',
    //   'tint': AppColors.mint,
    //   'badge': null,
    // },
    // {
    //   'id': 'public',
    //   'name': 'Public domain',
    //   'by': 'Aozora · classic manga',
    //   'count': '~40 series',
    //   'legal': 'Free · DRM-free',
    //   'tint': AppColors.blue,
    //   'badge': null,
    // },
  ];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => inject<MangaLibraryCubit>(),
      child: Builder(
        builder: (context) => Scaffold(
          backgroundColor: AppColors.bg,
          body: SafeArea(
            child: ListView(
              padding: EdgeInsets.fromLTRB(40.w, 40.h, 40.w, 100.h),
              children: [
                _buildHeader(),
                SizedBox(height: 24.h),
                _buildTabToggle(),
                SizedBox(height: 24.h),
                if (_tab == 'library')
                  const MangaLibraryTab()
                else
                  MangaBrowseTab(
                    sources: _sources,
                    onLibraryRequested: () {
                      setState(() => _tab = 'library');
                      context.read<MangaLibraryCubit>().load();
                    },
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'READ · LEARN VOCAB',
              style: Style().latin(
                fontSize: 32.sp,
                color: AppColors.textMuted,
                fontWeight: FontWeight.w600,
                letterSpacing: 1,
              ),
            ),
            Text(
              'Manga',
              style: Style().latin(
                fontSize: 56.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        Row(
          children: [
            AppIconButton(
              icon: Icons.search,
              size: AppSetting.setWidth(42),
              onTap: () {},
            ),
            SizedBox(width: 16.w),
            AppIconButton(
              icon: Icons.bookmark,
              color: AppColors.lavender,
              size: AppSetting.setWidth(42),
              onTap: () {},
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTabToggle() {
    return Container(
      padding: EdgeInsets.all(8.w),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppColors.line),
      ),
      child: Row(
        children: [
          _buildTabBtn('library', 'My library'),
          _buildTabBtn('browse', 'Browse sources'),
        ],
      ),
    );
  }

  Widget _buildTabBtn(String id, String label) {
    final isActive = _tab == id;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _tab = id),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: EdgeInsets.symmetric(vertical: 18.h),
          decoration: BoxDecoration(
            color: isActive ? AppColors.lavender : Colors.transparent,
            borderRadius: BorderRadius.circular(999),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: Style().latin(
              fontSize: 36.sp,
              fontWeight: FontWeight.w700,
              color: isActive ? AppColors.bg : AppColors.textMuted,
            ),
          ),
        ),
      ),
    );
  }
}
