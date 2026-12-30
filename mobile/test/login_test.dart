import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:restock/auth/auth_api.dart';
import 'package:restock/data/app_db.dart';
import 'package:restock/widgets/controls.dart';

import 'helpers/fake_app.dart';

const email = 'dara@example.com';

Future<void> tapText(WidgetTester tester, String text) async {
  final target = find.textContaining(text).last;
  await tester.ensureVisible(target);
  await tester.tap(target);
  await settle(tester);
}

Future<void> tapButton(WidgetTester tester, String label) async {
  final target = find.widgetWithText(PrimaryButton, label);
  await tester.ensureVisible(target);
  await tester.tap(target);
  await settle(tester);
}

Future<void> type(WidgetTester tester, int field, String text) async {
  await tester.enterText(find.byType(TextField).at(field), text);
  await tester.pump();
}

bool enabled(WidgetTester tester, String label) =>
    tester
        .widget<PrimaryButton>(find.widgetWithText(PrimaryButton, label))
        .onPressed !=
    null;

void main() {
  late TestApp app;
  setUp(() => app = TestApp());

  testWidgets('register, type the emailed code, and be logged in', (
    tester,
  ) async {
    await app.open(tester);
    await tapText(tester, 'Use email instead');
    expect(find.textContaining('Google'), findsNothing);
    await tapText(tester, 'Create account');
    await type(tester, 0, email);
    await type(tester, 1, 'short');
    await tapButton(tester, 'Create account');
    expect(find.text('Too short. Use at least 8 characters.'), findsOneWidget);
    expect(app.api.calls, isEmpty);

    await type(tester, 1, 'long enough');
    await tapButton(tester, 'Create account');
    expect(app.api.calls, ['register $email long enough']);
    expect(find.text('We sent a 6-digit code to $email.'), findsOneWidget);

    await type(tester, 0, '123456');
    await tapButton(tester, 'Verify');
    expect(find.text('You are logged in'), findsOneWidget);
    expect(app.tokens.token, 'refresh');
    final saved = await tester.runAsync(app.db.loadAccount);
    expect(saved!.email, email);
  });

  testWidgets('a wrong password never says which part was wrong', (
    tester,
  ) async {
    await app.open(tester);
    app.api.failures['login'] = const ServerRefused('login_failed');
    await tapText(tester, 'Use email instead');
    await type(tester, 0, 'not an email');
    await tapButton(tester, 'Log in');
    expect(
      find.text('This email is not right. Check it and try again.'),
      findsOneWidget,
    );
    await type(tester, 0, email);
    await type(tester, 1, 'wrong');
    await tapButton(tester, 'Log in');
    expect(
      find.text('Wrong email or password. Try again or reset your password.'),
      findsOneWidget,
    );
    expect(find.text(email), findsOneWidget);
  });

  testWidgets('too many logins wait until the time is up', (tester) async {
    await app.open(tester);
    app.api.failures['login'] = const ServerRefused(
      'rate_limited',
      retryAfter: Duration(minutes: 5),
    );
    await tapText(tester, 'Use email instead');
    await type(tester, 0, email);
    await type(tester, 1, 'wrong');
    await tapButton(tester, 'Log in');
    expect(find.textContaining('Too many tries. Try again in'), findsOneWidget);
    expect(enabled(tester, 'Log in'), isFalse);
  });

  testWidgets('an email that was never verified goes on to the code', (
    tester,
  ) async {
    await app.open(tester);
    app.api.failures['login'] = const ServerRefused('email_not_verified');
    await tapText(tester, 'Use email instead');
    await type(tester, 0, email);
    await type(tester, 1, 'long enough');
    await tapButton(tester, 'Log in');
    expect(find.text('Enter the code'), findsOneWidget);
  });

  testWidgets('change a forgotten password, then log in with it', (
    tester,
  ) async {
    await app.open(tester);
    await tapText(tester, 'Use email instead');
    await tapText(tester, 'Forgot password?');
    await type(tester, 0, email);
    await tapButton(tester, 'Send code');
    await type(tester, 0, '000000');
    await tapButton(tester, 'Verify');
    expect(find.textContaining('4 tries left'), findsOneWidget);
    final boxes = tester.widget<TextField>(find.byType(TextField));
    expect(boxes.focusNode!.hasFocus, isTrue);
    await type(tester, 0, '123456');
    await tapButton(tester, 'Verify');
    expect(find.text('Set a new password'), findsOneWidget);
    await type(tester, 0, 'brand new one');
    await tapButton(tester, 'Save password');
    expect(app.api.calls.last, 'resetPassword $email 123456 brand new one');
    expect(find.text('Password updated'), findsOneWidget);
    expect(find.text('Log in with your email.'), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('forgot password says when no account uses the email', (
    tester,
  ) async {
    const message =
        'No account uses this email. Check the spelling, or create an account.';
    await app.open(tester);
    app.api.failures['forgotPassword'] = const ServerRefused('email_not_found');
    await tapText(tester, 'Use email instead');
    await tapText(tester, 'Forgot password?');
    await type(tester, 0, 'typo@example.com');
    await tapButton(tester, 'Send code');
    expect(find.widgetWithText(FieldError, message), findsOneWidget);
    expect(find.text('typo@example.com'), findsOneWidget);
    app.api.failures.clear();
    await type(tester, 0, email);
    await tapButton(tester, 'Send code');
    expect(find.text(message), findsNothing);
    expect(find.text('We sent a 6-digit code to $email.'), findsOneWidget);
  });

  testWidgets('a code that ran out before saving goes back to the code', (
    tester,
  ) async {
    await app.open(tester);
    app.api.failures['resetPassword'] = const ServerRefused('code_expired');
    await tapText(tester, 'Use email instead');
    await tapText(tester, 'Forgot password?');
    await type(tester, 0, email);
    await tapButton(tester, 'Send code');
    await type(tester, 0, '123456');
    await tapButton(tester, 'Verify');
    await type(tester, 0, 'brand new one');
    await tapButton(tester, 'Save password');
    expect(find.text('This code has expired. Send a new one.'), findsOneWidget);
    await tapButton(tester, 'Send new code');
    expect(app.api.calls.last, 'resendEmailCode $email reset');
    expect(find.text('The code expires in 15 minutes.'), findsOneWidget);
  });

  testWidgets('five wrong codes ask for a new one', (tester) async {
    await app.open(tester);
    await type(tester, 0, '012 345 678');
    await tapButton(tester, 'Continue');
    expect(app.api.calls, ['sendPhoneCode +85512345678']);
    expect(
      find.text('We sent a 6-digit code to +855 12 345 678.'),
      findsOneWidget,
    );
    for (var i = 0; i < 5; i++) {
      await type(tester, 0, '000000');
      await tapButton(tester, 'Verify');
    }
    expect(find.text('Too many wrong codes. Send a new one.'), findsOneWidget);
    expect(find.widgetWithText(PrimaryButton, 'Verify'), findsNothing);
  });

  testWidgets('a wrong phone number is not sent', (tester) async {
    await app.open(tester);
    await type(tester, 0, '012 34');
    await tapButton(tester, 'Continue');
    expect(find.textContaining('This phone number is not right'), findsOne);
    expect(app.api.calls, isEmpty);
  });

  testWidgets('without internet the first login is off', (tester) async {
    await app.open(tester, online: false);
    expect(find.text('No internet connection'), findsOneWidget);
    expect(find.textContaining('Internet is needed'), findsNothing);
    expect(enabled(tester, 'Continue'), isFalse);
  });

  testWidgets('stays logged in offline, and log out clears the phone', (
    tester,
  ) async {
    const account = AccountRow(accountId: 'id', email: email);
    await app.open(tester, account: account, online: false);
    expect(find.text('You are logged in'), findsOneWidget);
    await tapText(tester, 'Log out');
    expect(find.text('Welcome to ReStock'), findsOneWidget);
    expect(app.tokens.token, isNull);
    expect(await tester.runAsync(app.db.loadAccount), isNull);
    expect(app.api.calls, ['logout saved']);
  });

  testWidgets('a login ended by the server goes back to login', (tester) async {
    const account = AccountRow(accountId: 'id', email: email);
    await app.open(tester, account: account);
    app.api.failures['refresh'] = const ServerRefused('token_revoked');
    await tapButton(tester, 'Check with the server');
    expect(find.text('Welcome to ReStock'), findsOneWidget);
  });

  testWidgets('KH and EN change every text and are remembered', (tester) async {
    await app.open(tester);
    await tester.tap(find.text('KH'));
    await settle(tester);
    expect(find.text('សូមស្វាគមន៍មកកាន់ ReStock'), findsOneWidget);
    final settings = await tester.runAsync(app.db.loadSettings);
    expect(settings!.language, 'km');
  });

  for (final language in ['en', 'km']) {
    testWidgets('fits a small phone with large text ($language)', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(320, 560);
      tester.view.devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = 1.5;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearAllTestValues);
      await app.open(tester, language: language);
      expect(tester.takeException(), isNull);
      final link = find.byType(LinkRow).last;
      await tester.ensureVisible(link);
      await tester.tap(link);
      await settle(tester);
      expect(tester.takeException(), isNull);
      final create = find.byType(LinkRow).last;
      await tester.ensureVisible(create);
      await tester.tap(create);
      await settle(tester);
      expect(tester.takeException(), isNull);
    });
  }
}
