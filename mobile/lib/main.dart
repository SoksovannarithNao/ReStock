import 'dart:ui' show PlatformDispatcher;

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';

import 'app/providers.dart';
import 'app/router.dart';
import 'app/theme.dart';
import 'data/app_db.dart';
import 'l10n/app_localizations.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final db = AppDb();
  final settings = await db.loadSettings();
  final phone = await DeviceInfoPlugin().androidInfo;
  final phoneName = phone.name.trim().isEmpty ? phone.model : phone.name;
  final start = StartData(
    deviceId: await db.loadDeviceId(),
    deviceName: phoneName.characters.take(100).toString(),
    appVersion: (await PackageInfo.fromPlatform()).version,
    account: await db.loadAccount(),
    language:
        settings.language ??
        (PlatformDispatcher.instance.locale.languageCode == 'km' ? 'km' : 'en'),
    darkTheme: settings.theme == 'dark',
  );
  runApp(
    ProviderScope(
      overrides: [
        startDataProvider.overrideWithValue(start),
        appDbProvider.overrideWithValue(db),
      ],
      child: const RestockApp(),
    ),
  );
}

class RestockApp extends ConsumerWidget {
  const RestockApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => MaterialApp.router(
    debugShowCheckedModeBanner: false,
    onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    locale: Locale(ref.watch(languageProvider)),
    theme: buildTheme(),
    routerConfig: ref.watch(routerProvider),
  );
}
