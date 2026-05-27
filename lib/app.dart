import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/bloc/locale/locale_bloc.dart';
import 'package:my_japan_tools/application/user/user_progress_bloc.dart';
import 'package:my_japan_tools/bloc/theme/theme_bloc.dart';
import 'package:my_japan_tools/bloc/podcast/download_cubit.dart';
import 'package:my_japan_tools/bloc/podcast/shadowing_player_cubit.dart';
import 'package:my_japan_tools/injection/injector.dart';
import 'package:my_japan_tools/utils/flavor/flavor_utils.dart';
import 'package:my_japan_tools/routing/route.dart';
import 'package:my_japan_tools/routing/route_observer.dart';
import 'package:my_japan_tools/theme/app_theme.dart';
import 'package:my_japan_tools/l10n/app_localizations.dart';

final appRouter = inject<AppRouter>();

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  @override
  Widget build(BuildContext context) {
    return OrientationBuilder(
      builder: (context, orientation) {
        return ScreenUtilInit(
          designSize: orientation == Orientation.portrait
              ? const Size(1080, 1920)
              /// Portrait design size
              : const Size(1920, 1080),

          /// Landscape design size
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (context, _) {
            return MultiBlocProvider(
              providers: [
                BlocProvider<ThemeBloc>(
                  create: (context) => ThemeBloc()..getTheme(),
                ),
                BlocProvider<LocaleBloc>(
                  create: (context) => LocaleBloc()..getLocale(),
                ),
                BlocProvider<UserProgressBloc>(
                  create: (context) => inject<UserProgressBloc>()..add(const UserProgressEvent.started()),
                ),
                BlocProvider<DownloadCubit>(
                  create: (context) => inject<DownloadCubit>(),
                ),
                BlocProvider<ShadowingPlayerCubit>(
                  create: (context) => inject<ShadowingPlayerCubit>(),
                ),
              ],
              child: BlocBuilder<ThemeBloc, ThemeState>(
                builder: (context, state) {
                  return state.maybeWhen(
                    loaded: (mode) {
                      return BlocBuilder<LocaleBloc, LocaleState>(
                        builder: (context, localeState) {
                          return localeState.maybeWhen(
                            loaded: (locale) {
                              return MaterialApp.router(
                                routerConfig: appRouter.config(
                                  navigatorObservers: () => [RouterObserver()],
                                  deepLinkBuilder: (deepLink) {
                                    if (deepLink.path.startsWith("/invoice")) {
                                      /// Do something
                                      return deepLink;
                                    } else {
                                      return DeepLink.defaultPath;
                                    }
                                  },
                                ),
                                theme: AppTheme.lightTheme,
                                darkTheme: AppTheme.darkTheme,
                                themeMode: mode,
                                title: flavor.current.name,
                                debugShowCheckedModeBanner: false,
                                locale: locale,
                                localizationsDelegates: const [
                                  AppLocalizations.delegate,
                                  GlobalMaterialLocalizations.delegate,
                                  GlobalWidgetsLocalizations.delegate,
                                  GlobalCupertinoLocalizations.delegate,
                                ],
                                supportedLocales:
                                    AppLocalizations.supportedLocales,
                                localeResolutionCallback:
                                    (deviceLocale, supportedLocales) {
                                      for (var supportedLocale
                                          in supportedLocales) {
                                        if (supportedLocale.languageCode ==
                                                deviceLocale?.languageCode &&
                                            supportedLocale.countryCode ==
                                                deviceLocale?.countryCode) {
                                          return supportedLocale;
                                        }
                                      }
                                      return supportedLocales.first;
                                    },
                                builder: (ctx, child) {
                                  return MediaQuery(
                                    data: MediaQuery.of(ctx).copyWith(),
                                    child: ScrollConfiguration(
                                      behavior: MyBehavior(),
                                      child:
                                          flavor.current.type == FlavorType.prod
                                          ? child!
                                          : child!,
                                    ),
                                  );
                                },
                              );
                            },
                            orElse: () => const SizedBox(),
                          );
                        },
                      );
                    },
                    orElse: () => const SizedBox(),
                  );
                },
              ),
            );
          },
        );
      },
    );
  }
}

class MyBehavior extends ScrollBehavior {
  Widget buildViewportChrome(
    BuildContext context,
    Widget child,
    AxisDirection axisDirection,
  ) {
    return child;
  }
}
