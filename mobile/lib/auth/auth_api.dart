import 'dart:async';

import 'package:dio/dio.dart';

enum CodePurpose { login, register, reset }

sealed class ApiFailure implements Exception {
  const ApiFailure();
}

class NoConnection extends ApiFailure {
  const NoConnection();
}

class ServerRefused extends ApiFailure {
  const ServerRefused(this.code, {this.retryAfter, this.reason});

  final String code;
  final Duration? retryAfter;
  final String? reason;
}

class LoginResult {
  const LoginResult({
    required this.refreshToken,
    required this.accountToken,
    required this.accountId,
    this.email,
    this.phone,
  });

  factory LoginResult.fromJson(Map<String, dynamic> json) {
    final account = json['account'] as Map<String, dynamic>;
    return LoginResult(
      refreshToken: json['refresh_token'] as String,
      accountToken: json['account_token'] as String,
      accountId: account['id'] as String,
      email: account['email'] as String?,
      phone: account['phone'] as String?,
    );
  }

  final String refreshToken;
  final String accountToken;
  final String accountId;
  final String? email;
  final String? phone;
}

class AuthApi {
  AuthApi(
    this._dio, {
    required this.deviceId,
    required this.deviceName,
    required this.language,
  });

  final Dio _dio;
  final String deviceId;
  final String? deviceName;
  final String Function() language;

  Map<String, Object?> get _device => {
    'device_id': deviceId,
    if (deviceName != null) 'device_name': deviceName,
  };

  Future<void> register(String email, String password) => _post('register', {
    'email': email,
    'password': password,
    'device_id': deviceId,
  });

  Future<LoginResult> login(String email, String password) async =>
      LoginResult.fromJson(
        await _post('login', {
          'email': email,
          'password': password,
          ..._device,
        }),
      );

  Future<LoginResult> verifyEmail(String email, String code) async =>
      LoginResult.fromJson(
        await _post('verify-email', {'email': email, 'code': code, ..._device}),
      );

  Future<void> sendPhoneCode(String phone) =>
      _post('phone/send-code', {'phone': phone, 'device_id': deviceId});

  Future<LoginResult> verifyPhone(String phone, String code) async =>
      LoginResult.fromJson(
        await _post('phone/verify', {'phone': phone, 'code': code, ..._device}),
      );

  Future<void> forgotPassword(String email) =>
      _post('forgot-password', {'email': email});

  Future<void> resendEmailCode(String email, CodePurpose purpose) =>
      _post('resend-code', {
        'email': email,
        'purpose': purpose == CodePurpose.reset
            ? 'reset_password'
            : 'verify_email',
      });

  Future<void> checkResetCode(String email, String code) =>
      _post('check-reset-code', {'email': email, 'code': code});

  Future<void> resetPassword(String email, String code, String password) =>
      _post('reset-password', {
        'email': email,
        'code': code,
        'new_password': password,
        'device_id': deviceId,
      });

  Future<LoginResult> refresh(String token) async => LoginResult.fromJson(
    await _post('refresh', {'refresh_token': token, 'device_id': deviceId}),
  );

  Future<void> logout(String token) =>
      _post('logout', {'refresh_token': token});

  Future<void> checkAccount(String accountToken) => _send(
    () => _dio.get<Object?>(
      '/v1/account',
      options: _options({'authorization': 'Bearer $accountToken'}),
    ),
  );

  Future<Map<String, dynamic>> _post(String path, Map<String, Object?> body) =>
      _send(
        () => _dio.post<Object?>(
          '/v1/auth/$path',
          data: body,
          options: _options(),
        ),
      );

  Options _options([Map<String, String> headers = const {}]) => Options(
    headers: {'accept-language': language(), ...headers},
    validateStatus: (_) => true,
  );

  Future<Map<String, dynamic>> _send(
    Future<Response<Object?>> Function() request,
  ) async {
    final Response<Object?> response;
    try {
      response = await request();
    } on DioException catch (error) {
      if (error.type == DioExceptionType.connectionError) {
        throw const NoConnection();
      }
      throw const ServerRefused('server_error');
    }
    final body = response.data;
    final json = body is Map<String, dynamic> ? body : <String, dynamic>{};
    final status = response.statusCode ?? 500;
    if (status >= 200 && status < 300) return json;
    final error = json['error'];
    final details = error is Map<String, dynamic> ? error : const {};
    final seconds = int.tryParse(response.headers.value('retry-after') ?? '');
    throw ServerRefused(
      details['code'] as String? ?? 'server_error',
      retryAfter: seconds == null ? null : Duration(seconds: seconds),
      reason: details['reason'] as String?,
    );
  }
}

Dio buildDio({required String baseUrl, required String appVersion}) => Dio(
  BaseOptions(
    baseUrl: baseUrl,
    connectTimeout: const Duration(seconds: 10),
    sendTimeout: const Duration(seconds: 15),
    receiveTimeout: const Duration(seconds: 15),
    headers: {'x-app-version': appVersion},
  ),
);
