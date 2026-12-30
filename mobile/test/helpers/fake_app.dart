import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:restock/app/providers.dart';
import 'package:restock/auth/auth_api.dart';
import 'package:restock/data/app_db.dart';
import 'package:restock/data/token_store.dart';
import 'package:restock/main.dart';

class FakeApi extends AuthApi {
  FakeApi()
    : super(Dio(), deviceId: 'device', deviceName: null, language: () => 'en');

  final calls = <String>[];
  final failures = <String, ApiFailure>{};
  String goodCode = '123456';

  Future<void> _call(String name, [String? code]) async {
    calls.add(name);
    final failure = failures[name.split(' ').first];
    if (failure != null) throw failure;
    if (code != null && code != goodCode) {
      throw const ServerRefused('code_wrong');
    }
  }

  LoginResult _result({String? email, String? phone}) => LoginResult(
    refreshToken: 'refresh',
    accountToken: 'account',
    accountId: 'id',
    email: email,
    phone: phone,
  );

  @override
  Future<void> register(String email, String password) =>
      _call('register $email $password');

  @override
  Future<LoginResult> login(String email, String password) async {
    await _call('login $email $password');
    return _result(email: email);
  }

  @override
  Future<LoginResult> verifyEmail(String email, String code) async {
    await _call('verifyEmail $email', code);
    return _result(email: email);
  }

  @override
  Future<void> sendPhoneCode(String phone) => _call('sendPhoneCode $phone');

  @override
  Future<LoginResult> verifyPhone(String phone, String code) async {
    await _call('verifyPhone $phone', code);
    return _result(phone: phone);
  }

  @override
  Future<void> forgotPassword(String email) => _call('forgotPassword $email');

  @override
  Future<void> resendEmailCode(String email, CodePurpose purpose) =>
      _call('resendEmailCode $email ${purpose.name}');

  @override
  Future<void> checkResetCode(String email, String code) =>
      _call('checkResetCode $email', code);

  @override
  Future<void> resetPassword(String email, String code, String password) =>
      _call('resetPassword $email $code $password');

  @override
  Future<LoginResult> refresh(String token) async {
    await _call('refresh $token');
    return _result();
  }

  @override
  Future<void> logout(String token) => _call('logout $token');

  @override
  Future<void> checkAccount(String accountToken) =>
      _call('checkAccount $accountToken');
}

class FakeTokenStore implements TokenStore {
  FakeTokenStore([this.token]);

  String? token;

  @override
  Future<String?> read() async => token;

  @override
  Future<void> write(String value) async => token = value;

  @override
  Future<void> clear() async => token = null;
}

class TestApp {
  final api = FakeApi();
  late final AppDb db;
  late final FakeTokenStore tokens;

  Future<void> open(
    WidgetTester tester, {
    AccountRow? account,
    bool online = true,
    String language = 'en',
  }) async {
    db = AppDb(NativeDatabase.memory());
    tokens = FakeTokenStore(account == null ? null : 'saved');
    addTearDown(db.close);
    await tester.runAsync(() async {
      await db.loadSettings();
      if (account != null) await db.saveAccount(account);
    });
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          startDataProvider.overrideWithValue(
            StartData(
              deviceId: 'device',
              deviceName: null,
              appVersion: '0.1.0',
              account: account,
              language: language,
              darkTheme: false,
            ),
          ),
          appDbProvider.overrideWithValue(db),
          tokenStoreProvider.overrideWithValue(tokens),
          authApiProvider.overrideWithValue(api),
          onlineProvider.overrideWith((ref) => Stream.value(online)),
        ],
        child: const RestockApp(),
      ),
    );
    await settle(tester);
  }
}

Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 6; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 5)),
    );
    await tester.pump(const Duration(milliseconds: 100));
  }
}
