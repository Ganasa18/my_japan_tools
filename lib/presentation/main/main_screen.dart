import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:my_japan_tools/presentation/widgets/bottom_nav.dart';
import 'package:my_japan_tools/routing/route.gr.dart';

@RoutePage()
class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AutoTabsScaffold(
        routes: const [
          HomeRoute(),
          VideoLibraryRoute(),
          QuizGeneratorRoute(),
          MangaLibraryRoute(),
          PodcastLibraryRoute(),
        ],
        bottomNavigationBuilder: (_, tabsRouter) {
          return AppBottomNav(
            currentIndex: tabsRouter.activeIndex,
            onTap: tabsRouter.setActiveIndex,
          );
        },
      );
  }
}
