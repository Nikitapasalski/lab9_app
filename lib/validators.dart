/// Функції валідації для полів форм.
/// Кожна функція повертає null, якщо значення коректне,
/// або текст помилки, якщо значення некоректне.
class Validators {
  static const int minPasswordLength = 7;

  static final RegExp _emailRegExp = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  static String? required(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Поле обов’язкове для заповнення';
    }
    return null;
  }

  static String? email(String? value) {
    final error = required(value);
    if (error != null) return error;
    if (!_emailRegExp.hasMatch(value!.trim())) {
      return 'Некоректний email';
    }
    return null;
  }

  static String? password(String? value) {
    final error = required(value);
    if (error != null) return error;
    if (value!.length < minPasswordLength) {
      return 'Пароль має містити щонайменше $minPasswordLength символів';
    }
    return null;
  }
}
