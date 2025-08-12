class Validators {
  static final RegExp _emailReg = RegExp(
    r"^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@"
    r"[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?"
    r"(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?)*$"
  );

  static bool isEmail(String v) => _emailReg.hasMatch(v.trim());

  static bool isPasswordStrong(String v) {
    if (v.length < 8) return false;
    final hasUpper = v.contains(RegExp(r'[A-Z]'));
    final hasLower = v.contains(RegExp(r'[a-z]'));
    final hasDigit = v.contains(RegExp(r'\d'));
    final hasSymbol = v.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>_\-\+=\[\]\\\/]'));
    return hasUpper && hasLower && hasDigit && hasSymbol;
  }
}
