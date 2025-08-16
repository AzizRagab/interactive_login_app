class AppValidator {
  /// تحقق من الإيميل
  static String? email(String? value) {
    if (value == null || value.isEmpty) {
      return "من فضلك أدخل الإيميل";
    }
    // Regex شهير جدًا للتحقق من صيغة الإيميل
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
      return "الإيميل غير صالح";
    }
    return null;
  }

  /// تحقق من كلمة المرور
  static String? password(String? value) {
    if (value == null || value.isEmpty) {
      return "من فضلك أدخل كلمة المرور";
    }
    if (value.length < 6) {
      return "كلمة المرور يجب أن تكون 6 أحرف على الأقل";
    }
    // شرط شهير: لازم تحتوي على رقم وحرف كبير وصغير
    if (!RegExp(r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d).+$').hasMatch(value)) {
      return "كلمة المرور يجب أن تحتوي على رقم وحرف كبير وصغير";
    }
    return null;
  }
}
