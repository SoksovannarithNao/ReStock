import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../app/providers.dart';
import '../app/theme.dart';
import '../l10n/app_localizations.dart';
import '../widgets/controls.dart';
import 'auth_api.dart';
import 'input_rules.dart';

class AuthPage extends ConsumerWidget {
  const AuthPage({
    super.key,
    required this.children,
    this.footer,
    this.failure,
    this.onBack,
  });

  final List<Widget> children;
  final Widget? footer;
  final ApiFailure? failure;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final offline = isOffline(ref);
    final (title, message) = failureText(l10n, failure);
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, box) => SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: box.maxHeight),
              child: IntrinsicHeight(
                child: Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: Space.x16,
                        vertical: onBack == null ? 0 : Space.x4,
                      ),
                      child: Row(
                        children: [
                          if (onBack != null)
                            IconButton(
                              constraints: const BoxConstraints.tightFor(
                                width: Space.tap,
                                height: Space.tap,
                              ),
                              iconSize: 24,
                              color: AppColors.textPrimary,
                              tooltip: l10n.back,
                              icon: const Icon(LucideIcons.chevronLeft),
                              onPressed: onBack,
                            ),
                          const Spacer(),
                          const ThemeSwitch(),
                          const SizedBox(width: Space.x8),
                          const LanguageSwitch(),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.fromLTRB(
                        Space.x24,
                        onBack == null ? Space.x20 : Space.x8,
                        Space.x24,
                        Space.x12,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        spacing: Space.x16,
                        children: [
                          if (offline)
                            AlertBanner(
                              icon: LucideIcons.wifiOff,
                              title: l10n.noInternet,
                              message: l10n.noInternetFirst,
                              action: l10n.retry,
                              onAction: () => ref.invalidate(onlineProvider),
                            )
                          else if (title != null)
                            AlertBanner(
                              icon: failure is NoConnection
                                  ? LucideIcons.wifiOff
                                  : LucideIcons.triangleAlert,
                              title: title,
                              message: message,
                            ),
                          ...children,
                        ],
                      ),
                    ),
                    if (footer == null)
                      const Spacer()
                    else
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: Space.x24,
                        ),
                        child: footer,
                      ),
                    if (!offline)
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: Space.x24),
                        child: OfflineNote(),
                      ),
                    const SizedBox(height: Space.x8),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

bool isOffline(WidgetRef ref) => ref.watch(onlineProvider).value == false;

(String?, String?) failureText(AppLocalizations l10n, ApiFailure? failure) =>
    switch (failure) {
      null => (null, null),
      NoConnection() => (l10n.noInternet, l10n.noInternetMessage),
      ServerRefused(code: 'rate_limited', :final retryAfter) => (
        l10n.tooManyTries(showWait(retryAfter ?? const Duration(minutes: 1))),
        null,
      ),
      ServerRefused(code: 'phone_login_unavailable') => (
        l10n.phoneLoginOff,
        null,
      ),
      ServerRefused() => (l10n.somethingWrong, l10n.somethingWrongMessage),
    };

class AuthHeading extends StatelessWidget {
  const AuthHeading({
    super.key,
    required this.title,
    required this.subtitle,
    this.logo = false,
  });

  final String title;
  final String subtitle;
  final bool logo;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      if (logo) ...[const AppLogo(), const SizedBox(height: Space.x16)],
      Semantics(header: true, child: Text(title, style: AppText.display)),
      const SizedBox(height: Space.x8),
      Text(subtitle, style: AppText.body),
    ],
  );
}

mixin SendsRequests<W extends ConsumerStatefulWidget> on ConsumerState<W> {
  bool busy = false;
  ApiFailure? failure;

  Future<void> send(
    Future<void> Function() request, {
    bool Function(ServerRefused refused)? onRefused,
  }) async {
    if (busy) return;
    FocusScope.of(context).unfocus();
    setState(() {
      busy = true;
      failure = null;
    });
    try {
      await request();
    } on ServerRefused catch (refused) {
      if (mounted && !(onRefused?.call(refused) ?? false)) failure = refused;
    } on ApiFailure catch (other) {
      failure = other;
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }
}

mixin CountsDown<W extends StatefulWidget> on State<W> {
  Timer? _timer;
  DateTime? _until;

  Duration get wait {
    final left = _until?.difference(DateTime.now()) ?? Duration.zero;
    return left > Duration.zero
        ? Duration(seconds: (left.inMilliseconds / 1000).ceil())
        : Duration.zero;
  }

  bool get waiting => wait > Duration.zero;

  void startWait(Duration duration) {
    _until = DateTime.now().add(duration);
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!waiting) timer.cancel();
      setState(() {});
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
