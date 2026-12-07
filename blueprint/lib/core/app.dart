import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:touchstone/core/i18n/translations.g.dart';
import 'package:touchstone/core/riverpod/riverpod_observers.dart';
import 'package:touchstone/core/routing/router.dart';
import 'package:touchstone/core/startup/app_startup_widget.dart';
import 'package:touchstone/core/startup/startup_providers.dart';
import 'package:touchstone/core/theme/app_colors.dart';
import 'package:touchstone/shared/constants/app_constants.dart';
import 'package:touchstone/shared/widgets/toast/toast_layer_view.dart';

class MyApp extends StatelessWidget {
  const MyApp({required this.packageInfo, super.key});

  final PackageInfo packageInfo;

  @override
  Widget build(BuildContext context) {
    return ProviderScope(
      observers: [RiverpodObserver()],
      overrides: [StartupProviders.packageInfo.overrideWithValue(packageInfo)],
      child: TranslationProvider(
        child: MaterialApp.router(
          debugShowCheckedModeBanner: false,
          theme: getAppThemeData(mode: ThemeMode.light, appColors: lightColors),
          routerConfig: router,
          builder: (_, child) => SquareColumn(
            child: AppStartupWidget(
              onLoaded: (_) => Stack(
                fit: StackFit.expand,
                children: [
                  child!,
                  // The toast lives above the Navigator, outside any Material:
                  // give it one so text renders with the default style.
                  const Material(
                    type: MaterialType.transparency,
                    child: ToastLayerView(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// On web, caps the app width to its height, so a landscape browser window
/// renders the app as a centered square with side margins painted in the app
/// background color. A portrait window, like any phone, keeps its full width.
class SquareColumn extends StatelessWidget {
  const SquareColumn({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (!kIsWeb) {
      return child;
    }
    return LayoutBuilder(
      builder: (context, constraints) {
        final height = constraints.maxHeight;
        final width = height;
        if (!height.isFinite || constraints.maxWidth <= width) {
          return child;
        }
        return ColoredBox(
          color: ThemeColors.background(context),
          child: Center(
            child: SizedBox(
              width: width,
              height: height,
              // AppText scales with the MediaQuery width. Reporting the
              // square width would blow text up, so report a phone's width
              // for this height: text keeps its phone size, the layout still
              // gets the whole square through its constraints.
              child: MediaQuery(
                data: MediaQuery.of(context).copyWith(
                  size: Size(height * AppConstants.portraitAspectRatio, height),
                ),
                child: child,
              ),
            ),
          ),
        );
      },
    );
  }
}
