import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../app/providers.dart';
import '../app/theme.dart';
import '../l10n/app_localizations.dart';
import '../widgets/controls.dart';
import '../widgets/form_field.dart';
import 'auth_api.dart';
import 'auth_page.dart';
import 'enter_code_screen.dart';
import 'input_rules.dart';

class LoginPhoneScreen extends ConsumerStatefulWidget {
  const LoginPhoneScreen({super.key});

  @override
  ConsumerState<LoginPhoneScreen> createState() => _LoginPhoneScreenState();
}

class _LoginPhoneScreenState extends ConsumerState<LoginPhoneScreen>
    with SendsRequests {
  final _phone = TextEditingController();
  bool _phoneWrong = false;

  @override
  void dispose() {
    _phone.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final phone = normalisePhone(_phone.text);
    setState(() => _phoneWrong = phone == null);
    if (phone == null) return;
    await send(() async {
      await ref.read(authApiProvider).sendPhoneCode(phone);
      if (!mounted) return;
      unawaited(
        context.push('/verify', extra: CodeRequest(CodePurpose.login, phone)),
      );
    }, onRefused: (refused) => _phoneWrong = refused.code == 'invalid_phone');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AuthPage(
      failure: failure,
      children: [
        AuthHeading(
          logo: true,
          title: l10n.welcomeTitle,
          subtitle: l10n.loginWithPhone,
        ),
        AppFormField(
          label: l10n.phoneNumber,
          controller: _phone,
          placeholder: '012 345 678',
          keyboardType: TextInputType.phone,
          autofillHints: const [AutofillHints.telephoneNumber],
          maxLength: 24,
          error: _phoneWrong ? l10n.wrongPhoneInput : null,
          onLeave: () => setState(
            () => _phoneWrong =
                _phone.text.isNotEmpty && normalisePhone(_phone.text) == null,
          ),
          onSubmitted: _submit,
          leading: Container(
            constraints: const BoxConstraints(minHeight: 53),
            padding: const EdgeInsets.all(Space.x16),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: Radii.input,
              border: Border.all(color: AppColors.border),
            ),
            child: const Text('+855', style: AppText.bodyStrong),
          ),
        ),
        PrimaryButton(
          label: l10n.continueLabel,
          busyLabel: busy ? l10n.sendingCode : null,
          onPressed: isOffline(ref) ? null : _submit,
        ),
        LinkRow(
          label: l10n.useEmail,
          onTap: busy ? null : () => context.go('/login/email'),
        ),
      ],
    );
  }
}

class LoginEmailScreen extends ConsumerStatefulWidget {
  const LoginEmailScreen({super.key});

  @override
  ConsumerState<LoginEmailScreen> createState() => _LoginEmailScreenState();
}

class _LoginEmailScreenState extends ConsumerState<LoginEmailScreen>
    with SendsRequests, CountsDown {
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _emailWrong = false;
  bool _loginWrong = false;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final email = _email.text.trim();
    setState(() {
      _emailWrong = !isEmail(email);
      _loginWrong = !_emailWrong && _password.text.isEmpty;
    });
    if (_emailWrong || _loginWrong || waiting) return;
    var unverified = false;
    await send(
      () async {
        final result = await ref
            .read(authApiProvider)
            .login(email, _password.text);
        await ref.read(sessionProvider.notifier).start(result);
      },
      onRefused: (refused) {
        switch (refused.code) {
          case 'login_failed':
            _loginWrong = true;
          case 'email_not_verified':
            unverified = true;
          case 'rate_limited':
            startWait(refused.retryAfter ?? const Duration(minutes: 1));
          default:
            return false;
        }
        return true;
      },
    );
    if (unverified && mounted) {
      await context.push(
        '/verify',
        extra: CodeRequest(CodePurpose.register, email),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AuthPage(
      failure: failure,
      footer: LinkRow(
        before: l10n.newToReStock,
        label: l10n.createAccount,
        onTap: busy ? null : () => context.push('/register'),
      ),
      children: [
        AuthHeading(
          logo: true,
          title: l10n.welcomeTitle,
          subtitle: l10n.loginWithEmail,
        ),
        AppFormField(
          label: l10n.email,
          controller: _email,
          placeholder: 'you@example.com',
          keyboardType: TextInputType.emailAddress,
          autofillHints: const [AutofillHints.email],
          inputAction: TextInputAction.next,
          error: _emailWrong ? l10n.wrongEmailInput : null,
          onLeave: () => setState(
            () => _emailWrong = _email.text.isNotEmpty && !isEmail(_email.text),
          ),
        ),
        Column(
          children: [
            AppFormField(
              label: l10n.password,
              controller: _password,
              placeholder: '••••••••',
              password: true,
              autofillHints: const [AutofillHints.password],
              maxLength: 200,
              error: waiting
                  ? l10n.tooManyLogins(showWait(wait))
                  : _loginWrong
                  ? l10n.wrongLogin
                  : null,
              onSubmitted: isOffline(ref) ? null : _submit,
            ),
            const SizedBox(height: Space.x8),
            LinkRow(
              label: l10n.forgotPassword,
              style: AppText.label,
              alignment: Alignment.centerRight,
              onTap: busy ? null : () => context.push('/forgot-password'),
            ),
          ],
        ),
        PrimaryButton(
          label: l10n.logIn,
          busyLabel: busy ? l10n.loggingIn : null,
          onPressed: isOffline(ref) || waiting ? null : _submit,
        ),
        LinkRow(
          label: l10n.usePhone,
          onTap: busy ? null : () => context.go('/login/phone'),
        ),
      ],
    );
  }
}

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen>
    with SendsRequests {
  final _email = TextEditingController();
  final _password = TextEditingController();
  late final _openPage = TapGestureRecognizer()
    ..onTap = () => showToast(context, AppLocalizations.of(context).notReady);
  bool _emailWrong = false;
  bool _passwordShort = false;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _openPage.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final email = _email.text.trim();
    setState(() {
      _emailWrong = !isEmail(email);
      _passwordShort = _password.text.length < minPasswordLength;
    });
    if (_emailWrong || _passwordShort) return;
    await send(() async {
      await ref.read(authApiProvider).register(email, _password.text);
      if (!mounted) return;
      unawaited(
        context.push(
          '/verify',
          extra: CodeRequest(CodePurpose.register, email),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final termsLink = AppText.captionStrong.copyWith(
      decoration: TextDecoration.underline,
    );
    return AuthPage(
      failure: failure,
      onBack: () => context.pop(),
      footer: LinkRow(
        before: l10n.haveAccount,
        label: l10n.logIn,
        onTap: busy ? null : () => context.pop(),
      ),
      children: [
        AuthHeading(title: l10n.registerTitle, subtitle: l10n.registerSubtitle),
        AppFormField(
          label: l10n.email,
          controller: _email,
          placeholder: 'you@example.com',
          keyboardType: TextInputType.emailAddress,
          autofillHints: const [AutofillHints.email],
          inputAction: TextInputAction.next,
          error: _emailWrong ? l10n.wrongEmailInput : null,
          onLeave: () => setState(
            () => _emailWrong = _email.text.isNotEmpty && !isEmail(_email.text),
          ),
        ),
        AppFormField(
          label: l10n.password,
          controller: _password,
          placeholder: '••••••••',
          password: true,
          autofillHints: const [AutofillHints.newPassword],
          maxLength: 200,
          hint: l10n.passwordHint,
          error: _passwordShort ? l10n.passwordShort : null,
          onLeave: () => setState(
            () => _passwordShort =
                _password.text.isNotEmpty &&
                _password.text.length < minPasswordLength,
          ),
          onSubmitted: isOffline(ref) ? null : _submit,
        ),
        PrimaryButton(
          label: l10n.createAccount,
          busyLabel: busy ? l10n.sendingCode : null,
          onPressed: isOffline(ref) ? null : _submit,
        ),
        Text.rich(
          TextSpan(
            text: l10n.termsBefore,
            children: [
              TextSpan(
                text: l10n.terms,
                style: termsLink,
                recognizer: _openPage,
              ),
              TextSpan(text: l10n.termsBetween),
              TextSpan(
                text: l10n.privacyPolicy,
                style: termsLink,
                recognizer: _openPage,
              ),
              TextSpan(text: l10n.termsAfter),
            ],
          ),
          textAlign: TextAlign.center,
          style: AppText.caption,
        ),
      ],
    );
  }
}

class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen>
    with SendsRequests {
  final _email = TextEditingController();
  bool _emailWrong = false;
  String? _unknownEmail;

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final email = _email.text.trim();
    setState(() {
      _emailWrong = !isEmail(email);
      _unknownEmail = null;
    });
    if (_emailWrong) return;
    await send(
      () async {
        await ref.read(authApiProvider).forgotPassword(email);
        if (!mounted) return;
        unawaited(
          context.push('/verify', extra: CodeRequest(CodePurpose.reset, email)),
        );
      },
      onRefused: (refused) {
        if (refused.code != 'email_not_found') return false;
        _unknownEmail = email;
        return true;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AuthPage(
      failure: failure,
      onBack: () => context.pop(),
      children: [
        AuthHeading(title: l10n.forgotPassword, subtitle: l10n.forgotSubtitle),
        AppFormField(
          label: l10n.email,
          controller: _email,
          placeholder: 'you@example.com',
          keyboardType: TextInputType.emailAddress,
          autofillHints: const [AutofillHints.email],
          error: _emailWrong
              ? l10n.wrongEmailInput
              : _unknownEmail != null && _unknownEmail == _email.text.trim()
              ? l10n.emailNotFound
              : null,
          onLeave: () => setState(
            () => _emailWrong = _email.text.isNotEmpty && !isEmail(_email.text),
          ),
          onSubmitted: isOffline(ref) ? null : _submit,
        ),
        PrimaryButton(
          label: l10n.sendCode,
          busyLabel: busy ? l10n.sendingCode : null,
          onPressed: isOffline(ref) ? null : _submit,
        ),
        LinkRow(
          label: l10n.backToLogin,
          onTap: busy ? null : () => context.pop(),
        ),
      ],
    );
  }
}

class NewPasswordScreen extends ConsumerStatefulWidget {
  const NewPasswordScreen({super.key, required this.email, required this.code});

  final String email;
  final String code;

  @override
  ConsumerState<NewPasswordScreen> createState() => _NewPasswordScreenState();
}

class _NewPasswordScreenState extends ConsumerState<NewPasswordScreen>
    with SendsRequests {
  final _password = TextEditingController();
  bool _passwordShort = false;

  @override
  void dispose() {
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() => _passwordShort = _password.text.length < minPasswordLength);
    if (_passwordShort) return;
    await send(
      () async {
        await ref
            .read(authApiProvider)
            .resetPassword(widget.email, widget.code, _password.text);
        if (!mounted) return;
        showToast(context, AppLocalizations.of(context).passwordUpdated);
        context.go('/login/email');
      },
      onRefused: (refused) {
        final codeDied = refused.code.startsWith('code_');
        if (codeDied) context.pop(true);
        return codeDied;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AuthPage(
      failure: failure,
      onBack: () => context.pop(),
      children: [
        AuthHeading(
          title: l10n.newPasswordTitle,
          subtitle: l10n.newPasswordSubtitle,
        ),
        AppFormField(
          label: l10n.newPassword,
          controller: _password,
          placeholder: '••••••••',
          password: true,
          autofillHints: const [AutofillHints.newPassword],
          maxLength: 200,
          hint: l10n.passwordHint,
          error: _passwordShort ? l10n.passwordShort : null,
          onLeave: () => setState(
            () => _passwordShort =
                _password.text.isNotEmpty &&
                _password.text.length < minPasswordLength,
          ),
          onSubmitted: isOffline(ref) ? null : _submit,
        ),
        PrimaryButton(
          label: l10n.savePassword,
          busyLabel: busy ? l10n.saving : null,
          onPressed: isOffline(ref) ? null : _submit,
        ),
      ],
    );
  }
}
