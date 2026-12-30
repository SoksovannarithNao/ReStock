// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Khmer Central Khmer (`km`).
class AppLocalizationsKm extends AppLocalizations {
  AppLocalizationsKm([String locale = 'km']) : super(locale);

  @override
  String get appTitle => 'ReStock';

  @override
  String get welcomeTitle => 'សូមស្វាគមន៍មកកាន់ ReStock';

  @override
  String get loginWithPhone => 'ចូលដោយប្រើលេខទូរស័ព្ទរបស់អ្នក។';

  @override
  String get loginWithEmail => 'ចូលដោយប្រើអ៊ីមែលរបស់អ្នក។';

  @override
  String get phoneNumber => 'លេខទូរស័ព្ទ';

  @override
  String get email => 'អ៊ីមែល';

  @override
  String get password => 'ពាក្យសម្ងាត់';

  @override
  String get useEmail => 'ប្រើអ៊ីមែលជំនួស';

  @override
  String get usePhone => 'ប្រើលេខទូរស័ព្ទជំនួស';

  @override
  String get forgotPassword => 'ភ្លេចពាក្យសម្ងាត់?';

  @override
  String get logIn => 'ចូលគណនី';

  @override
  String get newToReStock => 'ទើបប្រើ ReStock ដំបូង?';

  @override
  String get createAccount => 'បង្កើតគណនី';

  @override
  String get offlineNote =>
      'លើកដំបូងត្រូវការអ៊ីនធឺណិត។ បន្ទាប់មក ReStock អាចប្រើបានដោយគ្មានអ៊ីនធឺណិត។';

  @override
  String get continueLabel => 'បន្ត';

  @override
  String get retry => 'ព្យាយាមម្តងទៀត';

  @override
  String get enterCode => 'បញ្ចូលលេខកូដ';

  @override
  String codeSentTo(String destination) {
    return 'យើងបានផ្ញើលេខកូដ ៦ ខ្ទង់ទៅ $destination។';
  }

  @override
  String get wrongNumber => 'លេខខុស? កែ';

  @override
  String get wrongEmail => 'អ៊ីមែលខុស? កែ';

  @override
  String get codeExpires => 'លេខកូដនឹងផុតកំណត់ក្នុងរយៈពេល ១៥ នាទី។';

  @override
  String get verify => 'ផ្ទៀងផ្ទាត់';

  @override
  String get didntGetIt => 'មិនបានទទួលទេ?';

  @override
  String resendIn(String time) {
    return 'ផ្ញើម្តងទៀតក្នុង $time';
  }

  @override
  String get resend => 'ផ្ញើម្តងទៀត';

  @override
  String get sendNewCode => 'ផ្ញើលេខកូដថ្មី';

  @override
  String get registerTitle => 'បង្កើតគណនីរបស់អ្នក';

  @override
  String get registerSubtitle => 'រៀបចំហាងរបស់អ្នកក្នុងរយៈពេលមិនដល់មួយនាទី។';

  @override
  String get passwordHint => 'យ៉ាងតិច ៨ តួអក្សរ។';

  @override
  String get haveAccount => 'មានគណនីរួចហើយ?';

  @override
  String get forgotSubtitle =>
      'បញ្ចូលអ៊ីមែលរបស់អ្នក។ យើងនឹងផ្ញើលេខកូដ ៦ ខ្ទង់ ដើម្បីកំណត់ពាក្យសម្ងាត់ថ្មី។';

  @override
  String get sendCode => 'ផ្ញើលេខកូដ';

  @override
  String get backToLogin => 'ត្រឡប់ទៅការចូលគណនី';

  @override
  String get newPasswordTitle => 'កំណត់ពាក្យសម្ងាត់ថ្មី';

  @override
  String get newPasswordSubtitle =>
      'ជ្រើសពាក្យសម្ងាត់ដែលអ្នកមិនធ្លាប់ប្រើពីមុន។';

  @override
  String get newPassword => 'ពាក្យសម្ងាត់ថ្មី';

  @override
  String get savePassword => 'រក្សាទុកពាក្យសម្ងាត់';

  @override
  String get passwordUpdated => 'បានប្តូរពាក្យសម្ងាត់';

  @override
  String get wrongLogin =>
      'អ៊ីមែល ឬពាក្យសម្ងាត់មិនត្រឹមត្រូវ។ ព្យាយាមម្តងទៀត ឬកំណត់ពាក្យសម្ងាត់ថ្មី។';

  @override
  String wrongCode(int count) {
    return 'លេខកូដខុស។ ពិនិត្យសារ ហើយព្យាយាមម្តងទៀត។ នៅសល់ $count ដងទៀត។';
  }

  @override
  String get codeExpired => 'លេខកូដនេះផុតកំណត់ហើយ។ សូមផ្ញើលេខកូដថ្មី។';

  @override
  String get passwordShort => 'ខ្លីពេក។ ប្រើយ៉ាងតិច ៨ តួអក្សរ។';

  @override
  String get noInternet => 'គ្មានអ៊ីនធឺណិត';

  @override
  String get noInternetFirst =>
      'សូមភ្ជាប់ Wi-Fi ឬអ៊ីនធឺណិតទូរស័ព្ទ ដើម្បីចូលគណនីលើកដំបូង។ បន្ទាប់មក ReStock អាចប្រើបានដោយគ្មានអ៊ីនធឺណិត។';

  @override
  String get tooManyCodes => 'បញ្ចូលលេខកូដខុសច្រើនដងពេក។ សូមផ្ញើលេខកូដថ្មី។';

  @override
  String tooManyLogins(String time) {
    return 'ព្យាយាមច្រើនដងពេក។ សូមព្យាយាមម្តងទៀតក្នុង $time ឬកំណត់ពាក្យសម្ងាត់ថ្មី។';
  }

  @override
  String tryAgainIn(String time) {
    return 'សូមព្យាយាមម្តងទៀតក្នុង $time។';
  }

  @override
  String get wrongPhoneInput =>
      'លេខទូរស័ព្ទនេះមិនត្រឹមត្រូវ។ សូមពិនិត្យ ហើយព្យាយាមម្តងទៀត។';

  @override
  String get wrongEmailInput =>
      'អ៊ីមែលនេះមិនត្រឹមត្រូវ។ សូមពិនិត្យ ហើយព្យាយាមម្តងទៀត។';

  @override
  String get emailNotFound =>
      'គ្មានគណនីណាប្រើអ៊ីមែលនេះទេ។ សូមពិនិត្យអក្ខរាវិរុទ្ធ ឬបង្កើតគណនី។';

  @override
  String get somethingWrong => 'មានបញ្ហាកើតឡើង';

  @override
  String get somethingWrongMessage =>
      'ReStock មិនអាចធ្វើការនេះបានទេ។ សូមរង់ចាំមួយនាទី ហើយព្យាយាមម្តងទៀត។';

  @override
  String get noInternetMessage =>
      'សូមពិនិត្យ Wi-Fi ឬអ៊ីនធឺណិតទូរស័ព្ទ ហើយព្យាយាមម្តងទៀត។';

  @override
  String tooManyTries(String time) {
    return 'ព្យាយាមច្រើនដងពេក។ សូមព្យាយាមម្តងទៀតក្នុង $time។';
  }

  @override
  String get phoneLoginOff =>
      'ឥឡូវនេះមិនអាចចូលដោយលេខទូរស័ព្ទបានទេ។ សូមប្រើអ៊ីមែលជំនួស។';

  @override
  String get sendingCode => 'កំពុងផ្ញើលេខកូដ…';

  @override
  String get loggingIn => 'កំពុងចូលគណនី…';

  @override
  String get checking => 'កំពុងពិនិត្យ…';

  @override
  String get saving => 'កំពុងរក្សាទុក…';

  @override
  String get notReady => 'ទំព័រនេះមិនទាន់រួចរាល់ទេ។';

  @override
  String get logOut => 'ចេញពីគណនី';

  @override
  String get termsBefore => 'ដោយបង្កើតគណនី អ្នកយល់ព្រមតាម';

  @override
  String get terms => 'លក្ខខណ្ឌ';

  @override
  String get termsBetween => ' និង';

  @override
  String get privacyPolicy => 'គោលការណ៍ឯកជនភាព';

  @override
  String get termsAfter => '។';

  @override
  String get showPassword => 'បង្ហាញពាក្យសម្ងាត់';

  @override
  String get hidePassword => 'លាក់ពាក្យសម្ងាត់';

  @override
  String get back => 'ត្រឡប់';

  @override
  String get lightTheme => 'ផ្ទៃភ្លឺ';

  @override
  String get darkTheme => 'ផ្ទៃងងឹត';

  @override
  String get testTitle => 'អ្នកបានចូលគណនីហើយ';

  @override
  String get testSubtitle => 'នេះជាទំព័រសាកល្បង។ ទំព័រដើមនឹងនៅទីនេះពេលក្រោយ។';

  @override
  String get testCheck => 'ពិនិត្យជាមួយម៉ាស៊ីនមេ';

  @override
  String get testOk => 'ម៉ាស៊ីនមេស្គាល់ការចូលគណនីនេះ';
}
