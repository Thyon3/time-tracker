/// Utility class for validation operations
class ValidationUtils {
  /// Validate email address
  static bool isValidEmail(String email) {
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$'
    );
    return emailRegex.hasMatch(email);
  }

  /// Validate password strength
  static String? validatePassword(String password) {
    if (password.isEmpty) {
      return 'Password is required';
    }
    if (password.length < 6) {
      return 'Password must be at least 6 characters';
    }
    if (!password.contains(RegExp(r'[A-Z]'))) {
      return 'Password must contain at least one uppercase letter';
    }
    if (!password.contains(RegExp(r'[a-z]'))) {
      return 'Password must contain at least one lowercase letter';
    }
    if (!password.contains(RegExp(r'[0-9]'))) {
      return 'Password must contain at least one number';
    }
    return null;
  }

  /// Validate job name
  static String? validateJobName(String name) {
    if (name.isEmpty) {
      return 'Job name is required';
    }
    if (name.length < 2) {
      return 'Job name must be at least 2 characters';
    }
    if (name.length > 50) {
      return 'Job name must be less than 50 characters';
    }
    return null;
  }

  /// Validate hourly rate
  static String? validateHourlyRate(String rate) {
    if (rate.isEmpty) {
      return 'Hourly rate is required';
    }
    
    final rateValue = double.tryParse(rate);
    if (rateValue == null) {
      return 'Please enter a valid number';
    }
    if (rateValue < 0) {
      return 'Hourly rate cannot be negative';
    }
    if (rateValue > 9999) {
      return 'Hourly rate seems too high';
    }
    return null;
  }

  /// Validate comment
  static String? validateComment(String comment) {
    if (comment.length > 500) {
      return 'Comment must be less than 500 characters';
    }
    return null;
  }

  /// Validate required field
  static String? validateRequired(String value, String fieldName) {
    if (value.isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  /// Validate numeric input
  static String? validateNumeric(String value, {String? fieldName}) {
    if (value.isEmpty) {
      return fieldName != null ? '$fieldName is required' : null;
    }
    
    if (double.tryParse(value) == null) {
      return 'Please enter a valid number';
    }
    return null;
  }

  /// Validate positive number
  static String? validatePositiveNumber(String value, {String? fieldName}) {
    final numericError = validateNumeric(value, fieldName: fieldName);
    if (numericError != null) return numericError;
    
    final numValue = double.parse(value);
    if (numValue <= 0) {
      return 'Please enter a positive number';
    }
    return null;
  }

  /// Validate phone number (basic)
  static bool isValidPhone(String phone) {
    final phoneRegex = RegExp(r'^\+?[\d\s\-\(\)]+$');
    return phoneRegex.hasMatch(phone) && phone.length >= 10;
  }

  /// Validate URL
  static bool isValidUrl(String url) {
    try {
      final uri = Uri.parse(url);
      return uri.hasScheme && (uri.scheme == 'http' || uri.scheme == 'https');
    } catch (e) {
      return false;
    }
  }

  /// Sanitize string input
  static String sanitizeString(String input) {
    return input.trim();
  }

  /// Check if string contains only letters
  static bool isAlpha(String input) {
    return RegExp(r'^[a-zA-Z]+$').hasMatch(input);
  }

  /// Check if string contains only alphanumeric
  static bool isAlphanumeric(String input) {
    return RegExp(r'^[a-zA-Z0-9]+$').hasMatch(input);
  }
}
