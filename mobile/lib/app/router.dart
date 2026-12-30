import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../auth/enter_code_screen.dart';
import '../auth/logged_in_screen.dart';
import '../auth/login_screens.dart';
import 'providers.dart';

const _loginPath = '/login/phone';
const _homePath = '/home';

final routerProvider = Provider<GoRouter>((ref) {
  final changed = ValueNotifier(0);
  ref
    ..listen(sessionProvider, (_, _) => changed.value++)
    ..onDispose(changed.dispose);

  final router = GoRouter(
    initialLocation: _loginPath,
    refreshListenable: changed,
    redirect: (context, state) {
      final loggedIn = ref.read(sessionProvider) != null;
      final path = state.matchedLocation;
      if (loggedIn) return path == _homePath ? null : _homePath;
      final incomplete =
          (path == '/verify' || path == '/reset-password') &&
          state.extra == null;
      return path == _homePath || incomplete ? _loginPath : null;
    },
    routes: [
      GoRoute(path: _homePath, builder: (_, _) => const LoggedInScreen()),
      GoRoute(path: _loginPath, builder: (_, _) => const LoginPhoneScreen()),
      GoRoute(
        path: '/login/email',
        builder: (_, _) => const LoginEmailScreen(),
      ),
      GoRoute(path: '/register', builder: (_, _) => const RegisterScreen()),
      GoRoute(
        path: '/forgot-password',
        builder: (_, _) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: '/verify',
        builder: (_, state) =>
            EnterCodeScreen(request: state.extra! as CodeRequest),
      ),
      GoRoute(
        path: '/reset-password',
        builder: (_, state) {
          final (email, code) = state.extra! as (String, String);
          return NewPasswordScreen(email: email, code: code);
        },
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});
