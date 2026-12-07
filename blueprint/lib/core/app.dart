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
          builder: (_, child) => PortraitColumn(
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

/// On web, caps the app width to a portrait aspect ratio, so a landscape
/// browser window renders the app as a centered column with side margins
/// painted in the app background color.
class PortraitColumn extends StatelessWidget {
  const PortraitColumn({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (!kIsWeb) {
      return child;
    }
    return LayoutBuilder(
      builder: (context, constraints) {
        final height = constraints.maxHeight;
        final width = height * AppConstants.portraitAspectRatio;
        if (!height.isFinite || constraints.maxWidth <= width) {
          return child;
        }
        return ColoredBox(
          color: ThemeColors.background(context),
          child: Center(
            child: SizedBox(
              width: width,
              height: height,
              // AppText scales with MediaQuery width: report the column size.
              child: MediaQuery(
                data: MediaQuery.of(
                  context,
                ).copyWith(size: Size(width, height)),
                child: child,
              ),
            ),
          ),
        );
      },
    );
  }
}
