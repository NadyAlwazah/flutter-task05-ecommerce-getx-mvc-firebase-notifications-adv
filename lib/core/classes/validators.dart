class Validators {
  static String? validateFullName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Name is required";
    }
    if (value.trim().length < 2) {
      return "Name is too short";
    }
    return null;
  }

  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }

    final emailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@gmail\.com$');

    if (!emailRegex.hasMatch(value)) {
      return 'Enter a valid email';
    }

    return null;
  }

  static String? validatePassword(String? value, {String? message}) {
    if (value == null || value.isEmpty) {
      return "Password is required";
    }

    final regex = RegExp(
      r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[!@#\$%^&*-]).{8,}$',
    );

    if (!regex.hasMatch(value)) {
      return message ??
          "Password must contain uppercase, lowercase,\nnumber, and special character";
    }

    return null;
  }

  static String? validateField(String? value) {
    if (value == null || value.isEmpty) {
      return "Field is required";
    }
    return null;
  }

  static String? validateApiPassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Password is required";
    }

    final regex = RegExp(r'^[A-Za-z0-9]{8,}$');

    if (!regex.hasMatch(value)) {
      return "Password must contain only letters and numbers";
    }

    return null;
  }

  static String? validateRequiredField(
    String? value, {
    required String fieldName,
  }) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  static String? validateExpiry(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Expiry date is required";
    }

    if (value.length != 5 || !value.contains('/')) {
      return "Enter a valid expiry date (MM/YY)";
    }

    final parts = value.split('/');

    if (parts.length != 2) {
      return "Enter a valid expiry date (MM/YY)";
    }

    final month = int.tryParse(parts[0]);
    final year = int.tryParse(parts[1]);

    if (month == null || year == null) {
      return "Enter a valid expiry date (MM/YY)";
    }

    if (month < 1 || month > 12) {
      return "Month must be between 01 and 12";
    }

    final now = DateTime.now();
    final currentYear = now.year % 100;
    final currentMonth = now.month;

    if (year < currentYear || (year == currentYear && month < currentMonth)) {
      return "Card has expired";
    }

    return null;
  }
}
