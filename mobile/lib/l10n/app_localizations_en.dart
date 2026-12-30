// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'ReStock';

  @override
  String get welcomeTitle => 'Welcome to ReStock';

  @override
  String get loginWithPhone => 'Log in with your phone number.';

  @override
  String get loginWithEmail => 'Log in with your email.';

  @override
  String get phoneNumber => 'Phone number';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get useEmail => 'Use email instead';

  @override
  String get usePhone => 'Use phone number instead';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get logIn => 'Log in';

  @override
  String get newToReStock => 'New to ReStock?';

  @override
  String get createAccount => 'Create account';

  @override
  String get offlineNote =>
      'Internet is needed the first time. After that, ReStock works offline.';

  @override
  String get continueLabel => 'Continue';

  @override
  String get retry => 'Retry';

  @override
  String get enterCode => 'Enter the code';

  @override
  String codeSentTo(String destination) {
    return 'We sent a 6-digit code to $destination.';
  }

  @override
  String get wrongNumber => 'Wrong number? Edit';

  @override
  String get wrongEmail => 'Wrong email? Edit';

  @override
  String get codeExpires => 'The code expires in 15 minutes.';

  @override
  String get verify => 'Verify';

  @override
  String get didntGetIt => 'Didn\'t get it?';

  @override
  String resendIn(String time) {
    return 'Resend in $time';
  }

  @override
  String get resend => 'Resend';

  @override
  String get sendNewCode => 'Send new code';

  @override
  String get registerTitle => 'Create your account';

  @override
  String get registerSubtitle => 'Set up your shop in under a minute.';

  @override
  String get passwordHint => 'At least 8 characters.';

  @override
  String get haveAccount => 'Already have an account?';

  @override
  String get forgotSubtitle =>
      'Enter your email. We\'ll send you a 6-digit code to reset it.';

  @override
  String get sendCode => 'Send code';

  @override
  String get backToLogin => 'Back to log in';

  @override
  String get newPasswordTitle => 'Set a new password';

  @override
  String get newPasswordSubtitle =>
      'Choose a password you have not used before.';

  @override
  String get newPassword => 'New password';

  @override
  String get savePassword => 'Save password';

  @override
  String get passwordUpdated => 'Password updated';

  @override
  String get wrongLogin =>
      'Wrong email or password. Try again or reset your password.';

  @override
  String wrongCode(int count) {
    return 'Wrong code. Check the message and try again. $count tries left.';
  }

  @override
  String get codeExpired => 'This code has expired. Send a new one.';

  @override
  String get passwordShort => 'Too short. Use at least 8 characters.';

  @override
  String get noInternet => 'No internet connection';

  @override
  String get noInternetFirst =>
      'Connect to Wi-Fi or mobile data to log in the first time. After that, ReStock works offline.';

  @override
  String get tooManyCodes => 'Too many wrong codes. Send a new one.';

  @override
  String tooManyLogins(String time) {
    return 'Too many tries. Try again in $time, or reset your password.';
  }

  @override
  String tryAgainIn(String time) {
    return 'Try again in $time.';
  }

  @override
  String get wrongPhoneInput =>
      'This phone number is not right. Check it and try again.';

  @override
  String get wrongEmailInput =>
      'This email is not right. Check it and try again.';

  @override
  String get emailNotFound =>
      'No account uses this email. Check the spelling, or create an account.';

  @override
  String get somethingWrong => 'Something went wrong';

  @override
  String get somethingWrongMessage =>
      'ReStock could not finish this. Wait a minute, then try again.';

  @override
  String get noInternetMessage =>
      'Check your Wi-Fi or mobile data, then try again.';

  @override
  String tooManyTries(String time) {
    return 'Too many tries. Try again in $time.';
  }

  @override
  String get phoneLoginOff =>
      'Phone login is not working right now. Use email instead.';

  @override
  String get sendingCode => 'Sending code…';

  @override
  String get loggingIn => 'Logging in…';

  @override
  String get checking => 'Checking…';

  @override
  String get saving => 'Saving…';

  @override
  String get notReady => 'This page is not ready yet.';

  @override
  String get logOut => 'Log out';

  @override
  String get termsBefore => 'By creating an account you agree to the ';

  @override
  String get terms => 'Terms';

  @override
  String get termsBetween => ' and ';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get termsAfter => '.';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get back => 'Back';

  @override
  String get lightTheme => 'Light theme';

  @override
  String get darkTheme => 'Dark theme';

  @override
  String get testTitle => 'You are logged in';

  @override
  String get testSubtitle => 'This is a test page. Home comes here later.';

  @override
  String get testCheck => 'Check with the server';

  @override
  String get testOk => 'The server knows this login';
}
