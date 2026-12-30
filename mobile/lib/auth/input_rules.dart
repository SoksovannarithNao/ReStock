final _email = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');

const minPasswordLength = 8;

bool isEmail(String value) => _email.hasMatch(value.trim());

String? normalisePhone(String value) {
  final typed = value.replaceAll(RegExp(r'[\s().-]'), '');
  var phone = '+855$typed';
  if (typed.startsWith('+')) {
    phone = typed;
  } else if (typed.startsWith('00')) {
    phone = '+${typed.substring(2)}';
  } else if (typed.startsWith('0')) {
    phone = '+855${typed.substring(1)}';
  } else if (typed.startsWith('855')) {
    phone = '+$typed';
  }
  if (phone.startsWith('+8550')) phone = '+855${phone.substring(5)}';
  final valid = phone.startsWith('+855')
      ? RegExp(r'^\+855[1-9]\d{7,8}$')
      : RegExp(r'^\+[1-9]\d{7,14}$');
  return valid.hasMatch(phone) ? phone : null;
}

String showPhone(String phone) {
  if (!phone.startsWith('+855')) return phone;
  final digits = phone.substring(4);
  return '+855 ${digits.substring(0, 2)} ${digits.substring(2, 5)} ${digits.substring(5)}';
}

String showWait(Duration wait) {
  final seconds = (wait.inSeconds % 60).toString().padLeft(2, '0');
  if (wait.inHours == 0) return '${wait.inMinutes}:$seconds';
  final minutes = (wait.inMinutes % 60).toString().padLeft(2, '0');
  return '${wait.inHours}:$minutes:$seconds';
}
