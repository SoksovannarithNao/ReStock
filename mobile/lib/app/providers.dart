import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../auth/auth_api.dart';
import '../data/app_db.dart';
import '../data/token_store.dart';

class StartData {
  const StartData({
    required this.deviceId,
    required this.deviceName,
    required this.appVersion,
    required this.account,
    required this.language,
    required this.darkTheme,
  });

  final String deviceId;
  final String? deviceName;
  final String appVersion;
  final AccountRow? account;
  final String language;
  final bool darkTheme;
}

const _baseUrl = String.fromEnvironment(
  'API_BASE_URL',
  defaultValue: 'http://10.0.2.2:3000',
);

final startDataProvider = Provider<StartData>(
  (ref) => throw UnimplementedError(),
);
final appDbProvider = Provider<AppDb>((ref) => throw UnimplementedError());
final tokenStoreProvider = Provider<TokenStore>(
  (ref) => const SecureTokenStore(),
);

final onlineProvider = StreamProvider<bool>((ref) async* {
  bool online(List<ConnectivityResult> results) =>
      results.any((r) => r != ConnectivityResult.none);
  final connectivity = Connectivity();
  yield online(await connectivity.checkConnectivity());
  yield* connectivity.onConnectivityChanged.map(online);
});

final languageProvider = NotifierProvider<LanguageNotifier, String>(
  LanguageNotifier.new,
);

class LanguageNotifier extends Notifier<String> {
  @override
  String build() => ref.read(startDataProvider).language;

  Future<void> choose(String language) async {
    state = language;
    await ref
        .read(appDbProvider)
        .saveSettings(SettingsCompanion(language: Value(language)));
  }
}

final darkThemeProvider = NotifierProvider<DarkThemeNotifier, bool>(
  DarkThemeNotifier.new,
);

class DarkThemeNotifier extends Notifier<bool> {
  @override
  bool build() => ref.read(startDataProvider).darkTheme;

  Future<void> choose(bool dark) async {
    state = dark;
    await ref
        .read(appDbProvider)
        .saveSettings(SettingsCompanion(theme: Value(dark ? 'dark' : 'light')));
  }
}

final authApiProvider = Provider<AuthApi>((ref) {
  final start = ref.read(startDataProvider);
  return AuthApi(
    buildDio(baseUrl: _baseUrl, appVersion: start.appVersion),
    deviceId: start.deviceId,
    deviceName: start.deviceName,
    language: () => ref.read(languageProvider),
  );
});

final sessionProvider = NotifierProvider<SessionNotifier, AccountRow?>(
  SessionNotifier.new,
);

class SessionNotifier extends Notifier<AccountRow?> {
  String? _accountToken;
  Future<String>? _refreshing;

  @override
  AccountRow? build() => ref.read(startDataProvider).account;

  AuthApi get _api => ref.read(authApiProvider);
  TokenStore get _tokens => ref.read(tokenStoreProvider);

  Future<void> start(LoginResult result) async {
    final account = AccountRow(
      accountId: result.accountId,
      email: result.email,
      phone: result.phone,
    );
    await _tokens.write(result.refreshToken);
    await ref.read(appDbProvider).saveAccount(account);
    _accountToken = result.accountToken;
    state = account;
  }

  Future<void> checkWithServer() async {
    final token = _accountToken ?? await _refresh();
    try {
      await _api.checkAccount(token);
    } on ServerRefused catch (error) {
      if (!_isTokenError(error)) rethrow;
      await _api.checkAccount(await _refresh());
    }
  }

  Future<void> logOut() async {
    final token = await _tokens.read();
    await _forget();
    if (token == null) return;
    try {
      await _api.logout(token);
    } on ApiFailure {
      return;
    }
  }

  bool _isTokenError(ServerRefused error) => error.code.startsWith('token_');

  Future<String> _refresh() =>
      _refreshing ??= _swapToken().whenComplete(() => _refreshing = null);

  Future<String> _swapToken() async {
    final token = await _tokens.read();
    if (token == null) {
      await _forget();
      throw const ServerRefused('token_missing');
    }
    try {
      final result = await _api.refresh(token);
      await _tokens.write(result.refreshToken);
      return _accountToken = result.accountToken;
    } on ServerRefused catch (error) {
      if (_isTokenError(error)) await _forget();
      rethrow;
    }
  }

  Future<void> _forget() async {
    _accountToken = null;
    await _tokens.clear();
    await ref.read(appDbProvider).clearAccount();
    state = null;
  }
}
