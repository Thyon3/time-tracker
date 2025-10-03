/// Utility class for string operations
class StringUtils {
  /// Capitalize first letter of string
  static String capitalize(String input) {
    if (input.isEmpty) return input;
    return input[0].toUpperCase() + input.substring(1).toLowerCase();
  }

  /// Capitalize first letter of each word
  static String capitalizeWords(String input) {
    return input.split(' ').map((word) => capitalize(word)).join(' ');
  }

  /// Convert string to title case
  static String toTitleCase(String input) {
    return capitalizeWords(input);
  }

  /// Truncate string to specified length
  static String truncate(String input, int maxLength, {String suffix = '...'}) {
    if (input.length <= maxLength) return input;
    return input.substring(0, maxLength - suffix.length) + suffix;
  }

  /// Remove extra whitespace
  static String removeExtraWhitespace(String input) {
    return input.replaceAll(RegExp(r'\s+'), ' ').trim();
  }

  /// Check if string is empty or only whitespace
  static bool isEmpty(String? input) {
    return input == null || input.trim().isEmpty;
  }

  /// Check if string is not empty
  static bool isNotEmpty(String? input) {
    return !isEmpty(input);
  }

  /// Convert string to null if empty
  static String? nullIfEmpty(String? input) {
    return isEmpty(input) ? null : input;
  }

  /// Reverse string
  static String reverse(String input) {
    return input.split('').reversed.join('');
  }

  /// Count words in string
  static int countWords(String input) {
    if (isEmpty(input)) return 0;
    return removeExtraWhitespace(input).split(' ').length;
  }

  /// Check if string contains only letters
  static bool isAlpha(String input) {
    return RegExp(r'^[a-zA-Z]+$').hasMatch(input);
  }

  /// Check if string contains only numbers
  static bool isNumeric(String input) {
    return RegExp(r'^[0-9]+$').hasMatch(input);
  }

  /// Check if string contains only alphanumeric
  static bool isAlphanumeric(String input) {
    return RegExp(r'^[a-zA-Z0-9]+$').hasMatch(input);
  }

  /// Extract numbers from string
  static List<double> extractNumbers(String input) {
    final matches = RegExp(r'\d+\.?\d*').allMatches(input);
    return matches.map((match) => double.parse(match.group(0)!)).toList();
  }

  /// Remove all non-alphanumeric characters
  static String removeNonAlphanumeric(String input) {
    return input.replaceAll(RegExp(r'[^a-zA-Z0-9]'), '');
  }

  /// Generate random string
  static String randomString(int length, {bool includeNumbers = true}) {
    final chars = includeNumbers 
        ? 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789'
        : 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
    final random = DateTime.now().millisecondsSinceEpoch;
    
    return String.fromCharCodes(
      Iterable.generate(length, (index) => 
        chars.codeUnitAt((random + index) % chars.length))
    );
  }

  /// Mask string (useful for sensitive data)
  static String mask(String input, {int visibleChars = 4, String maskChar = '*'}) {
    if (input.length <= visibleChars) return input;
    
    final visible = input.substring(0, visibleChars);
    final masked = maskChar * (input.length - visibleChars);
    
    return visible + masked;
  }

  /// Check if string is a valid email (basic)
  static bool isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  /// Check if string is a valid URL (basic)
  static bool isValidUrl(String url) {
    try {
      final uri = Uri.parse(url);
      return uri.hasScheme && (uri.scheme == 'http' || uri.scheme == 'https');
    } catch (e) {
      return false;
    }
  }

  /// Convert camelCase to snake_case
  static String camelToSnake(String input) {
    return input
        .replaceAllMapped(RegExp(r'[A-Z]'), (match) => '_${match.group(0)!.toLowerCase()}')
        .toLowerCase();
  }

  /// Convert snake_case to camelCase
  static String snakeToCamel(String input) {
    final parts = input.split('_');
    return parts.first + parts.skip(1).map((part) => capitalize(part)).join('');
  }

  /// Get string similarity score (simple implementation)
  static double similarity(String a, String b) {
    final longer = a.length > b.length ? a : b;
    final shorter = a.length > b.length ? b : a;
    
    if (longer.isEmpty) return 1.0;
    
    final editDistance = _levenshteinDistance(longer, shorter);
    return (longer.length - editDistance) / longer.length;
  }

  /// Calculate Levenshtein distance
  static int _levenshteinDistance(String a, String b) {
    final matrix = List.generate(
      a.length + 1,
      (i) => List.generate(b.length + 1, (j) => 0),
    );

    for (var i = 0; i <= a.length; i++) {
      matrix[i][0] = i;
    }
    for (var j = 0; j <= b.length; j++) {
      matrix[0][j] = j;
    }

    for (var i = 1; i <= a.length; i++) {
      for (var j = 1; j <= b.length; j++) {
        final cost = a[i - 1] == b[j - 1] ? 0 : 1;
        matrix[i][j] = [
          matrix[i - 1][j] + 1,
          matrix[i][j - 1] + 1,
          matrix[i - 1][j - 1] + cost,
        ].reduce((a, b) => a < b ? a : b);
      }
    }

    return matrix[a.length][b.length];
  }
}
