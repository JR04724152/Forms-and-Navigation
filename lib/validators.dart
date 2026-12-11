String? requiredField(String? v) =>
    (v == null || v.trim().isEmpty) ? 'Required' : null;

final _emailRegex = RegExp(r'^[\w\.\-]+@([\w\-]+\.)+[a-zA-Z]{2,}$');

String? validateEmail(String? v) {
  if (requiredField(v) != null) return 'Required';
  return _emailRegex.hasMatch(v!.trim()) ? null : 'Enter a valid email address';
}

final _studentNoRegex = RegExp(r'^\d{4}-\d{5}$');

String? validateStudentNo(String? v) {
  if (requiredField(v) != null) return 'Required';
  return _studentNoRegex.hasMatch(v!.trim())
      ? null
      : 'Use the format 2024-12345';
}

String? validatePassword(String? v) {
  if (v == null || v.isEmpty) return 'Required';
  return v.length >= 8 ? null : 'Password must be at least 8 characters';
}

String? validateConfirmPassword(String? v, String password) {
  if (v == null || v.isEmpty) return 'Required';
  return v == password ? null : 'Passwords do not match';
}