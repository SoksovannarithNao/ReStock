import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../app/providers.dart';
import '../app/theme.dart';
import '../l10n/app_localizations.dart';
import '../widgets/controls.dart';
import 'auth_api.dart';
import 'auth_page.dart';
import 'input_rules.dart';

class CodeRequest {
  const CodeRequest(this.purpose, this.to);

  final CodePurpose purpose;
  final String to;

  bool get byPhone => purpose == CodePurpose.login;
}

enum _CodeState { typing, wrong, expired, dead }

class EnterCodeScreen extends ConsumerStatefulWidget {
  const EnterCodeScreen({super.key, required this.request});

  final CodeRequest request;

  @override
  ConsumerState<EnterCodeScreen> createState() => _EnterCodeScreenState();
}

class _EnterCodeScreenState extends ConsumerState<EnterCodeScreen>
    with SendsRequests, CountsDown {
  static const _length = 6;
  static const _tries = 5;
  static const _resendWait = Duration(minutes: 1);

  final _code = TextEditingController();
  final _focus = FocusNode();
  _CodeState _state = _CodeState.typing;
  int _triesLeft = _tries;
  bool _blocked = false;
  bool _resending = false;

  bool get _needsNewCode =>
      _state == _CodeState.expired || _state == _CodeState.dead;

  @override
  void initState() {
    super.initState();
    startWait(_resendWait);
    _code.addListener(() => setState(() {}));
    _focus.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _code.dispose();
    _focus.dispose();
    super.dispose();
  }

  Future<void> _verify() async {
    final code = _code.text;
    if (code.length < _length) {
      _focus.requestFocus();
      return;
    }
    final api = ref.read(authApiProvider);
    final session = ref.read(sessionProvider.notifier);
    final to = widget.request.to;
    var checked = false;
    await send(
      () async {
        switch (widget.request.purpose) {
          case CodePurpose.login:
            await session.start(await api.verifyPhone(to, code));
          case CodePurpose.register:
            await session.start(await api.verifyEmail(to, code));
          case CodePurpose.reset:
            await api.checkResetCode(to, code);
            checked = true;
        }
      },
      onRefused: (refused) {
        if (refused.code == 'code_expired') {
          _state = _CodeState.expired;
        } else if (refused.code == 'code_wrong') {
          _triesLeft -= 1;
          _state = _triesLeft > 0 ? _CodeState.wrong : _CodeState.dead;
          _code.clear();
          if (_state == _CodeState.wrong) _focus.requestFocus();
        } else {
          return false;
        }
        return true;
      },
    );
    if (!checked || !mounted) return;
    final codeDied = await context.push<bool>(
      '/reset-password',
      extra: (to, code),
    );
    if (codeDied == true && mounted) {
      setState(() => _state = _CodeState.expired);
    }
  }

  Future<void> _resend() async {
    final api = ref.read(authApiProvider);
    final CodeRequest(:to, :purpose, :byPhone) = widget.request;
    _resending = true;
    await send(
      () async {
        await (byPhone
            ? api.sendPhoneCode(to)
            : api.resendEmailCode(to, purpose));
        if (!mounted) return;
        _code.clear();
        _state = _CodeState.typing;
        _triesLeft = _tries;
        _blocked = false;
        startWait(_resendWait);
        _focus.requestFocus();
      },
      onRefused: (refused) {
        if (refused.code != 'rate_limited') return false;
        _blocked = true;
        startWait(refused.retryAfter ?? _resendWait);
        return true;
      },
    );
    _resending = false;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final request = widget.request;
    final offline = isOffline(ref);
    final error = _blocked && waiting
        ? l10n.tryAgainIn(showWait(wait))
        : switch (_state) {
            _CodeState.typing => null,
            _CodeState.wrong => l10n.wrongCode(_triesLeft),
            _CodeState.expired => l10n.codeExpired,
            _CodeState.dead => l10n.tooManyCodes,
          };
    return AuthPage(
      failure: failure,
      onBack: () => context.pop(),
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AuthHeading(
              title: l10n.enterCode,
              subtitle: l10n.codeSentTo(
                request.byPhone ? showPhone(request.to) : request.to,
              ),
            ),
            const SizedBox(height: Space.x8),
            LinkRow(
              label: request.byPhone ? l10n.wrongNumber : l10n.wrongEmail,
              alignment: Alignment.centerLeft,
              onTap: busy ? null : () => context.pop(),
            ),
          ],
        ),
        _CodeBoxes(
          label: l10n.enterCode,
          controller: _code,
          focus: _focus,
          length: _length,
          wrong: _state != _CodeState.typing,
          onSubmitted: offline || _needsNewCode ? null : _verify,
        ),
        Semantics(
          liveRegion: error != null,
          child: Text(
            error ?? l10n.codeExpires,
            style: error == null ? AppText.caption : AppText.captionStrong,
          ),
        ),
        PrimaryButton(
          label: _needsNewCode ? l10n.sendNewCode : l10n.verify,
          busyLabel: busy
              ? (_resending ? l10n.sendingCode : l10n.checking)
              : null,
          onPressed: offline || (_needsNewCode && _blocked && waiting)
              ? null
              : _needsNewCode
              ? _resend
              : _verify,
        ),
        if (!_needsNewCode)
          LinkRow(
            before: l10n.didntGetIt,
            label: waiting ? l10n.resendIn(showWait(wait)) : l10n.resend,
            onTap: waiting || busy || offline ? null : _resend,
          ),
      ],
    );
  }
}

class _CodeBoxes extends StatelessWidget {
  const _CodeBoxes({
    required this.label,
    required this.controller,
    required this.focus,
    required this.length,
    required this.wrong,
    required this.onSubmitted,
  });

  final String label;
  final TextEditingController controller;
  final FocusNode focus;
  final int length;
  final bool wrong;
  final VoidCallback? onSubmitted;

  @override
  Widget build(BuildContext context) {
    final code = controller.text;
    return Stack(
      children: [
        ExcludeSemantics(
          child: Row(
            spacing: Space.x8,
            children: [
              for (var i = 0; i < length; i++) Expanded(child: _box(code, i)),
            ],
          ),
        ),
        Positioned.fill(
          child: Semantics(
            label: label,
            child: TextField(
              controller: controller,
              focusNode: focus,
              autofocus: true,
              keyboardType: TextInputType.number,
              autofillHints: const [AutofillHints.oneTimeCode],
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(length),
              ],
              showCursor: false,
              enableInteractiveSelection: false,
              style: const TextStyle(color: Colors.transparent),
              decoration: const InputDecoration(border: InputBorder.none),
              onSubmitted: (_) => onSubmitted?.call(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _box(String code, int index) {
    final active = focus.hasFocus && index == code.length;
    final strong = active || wrong;
    return Container(
      height: 56,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: Radii.input,
        border: Border.all(
          color: strong ? AppColors.borderStrong : AppColors.border,
          width: strong ? Borders.strong : Borders.thin,
        ),
      ),
      child: index < code.length
          ? Text(
              code[index],
              textScaler: TextScaler.noScaling,
              style: AppText.title,
            )
          : active
          ? Container(width: 2, height: 24, color: AppColors.primary)
          : null,
    );
  }
}
