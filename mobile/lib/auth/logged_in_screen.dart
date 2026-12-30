import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../app/providers.dart';
import '../l10n/app_localizations.dart';
import '../widgets/controls.dart';
import 'auth_page.dart';
import 'input_rules.dart';

class LoggedInScreen extends ConsumerStatefulWidget {
  const LoggedInScreen({super.key});

  @override
  ConsumerState<LoggedInScreen> createState() => _LoggedInScreenState();
}

class _LoggedInScreenState extends ConsumerState<LoggedInScreen>
    with SendsRequests {
  Future<void> _check() => send(() async {
    await ref.read(sessionProvider.notifier).checkWithServer();
    if (mounted) showToast(context, AppLocalizations.of(context).testOk);
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final account = ref.watch(sessionProvider);
    final phone = account?.phone;
    return AuthPage(
      failure: failure,
      children: [
        AuthHeading(
          logo: true,
          title: l10n.testTitle,
          subtitle:
              '${account?.email ?? (phone == null ? '' : showPhone(phone))}\n${l10n.testSubtitle}',
        ),
        PrimaryButton(
          label: l10n.testCheck,
          busyLabel: busy ? l10n.checking : null,
          onPressed: _check,
        ),
        LinkRow(
          label: l10n.logOut,
          onTap: busy ? null : ref.read(sessionProvider.notifier).logOut,
        ),
      ],
    );
  }
}
