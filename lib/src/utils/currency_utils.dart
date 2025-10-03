import 'package:intl/intl.dart';

/// Utility class for currency operations
class CurrencyUtils {
  static const Map<String, String> _currencySymbols = {
    'USD': '\$',
    'EUR': '€',
    'GBP': '£',
    'JPY': '¥',
    'CAD': 'C\$',
    'AUD': 'A\$',
    'CHF': 'CHF',
    'CNY': '¥',
    'INR': '₹',
    'BRL': 'R\$',
  };

  static const Map<String, int> _decimalDigits = {
    'USD': 2,
    'EUR': 2,
    'GBP': 2,
    'JPY': 0,
    'CAD': 2,
    'AUD': 2,
    'CHF': 2,
    'CNY': 2,
    'INR': 2,
    'BRL': 2,
  };

  /// Format currency amount
  static String formatCurrency(
    double amount, {
    String currencyCode = 'USD',
    bool showSymbol = true,
    int? decimalDigits,
  }) {
    final digits = decimalDigits ?? _decimalDigits[currencyCode] ?? 2;
    final symbol = _currencySymbols[currencyCode] ?? currencyCode;
    
    final formatter = NumberFormat.currency(
      symbol: showSymbol ? symbol : '',
      decimalDigits: digits,
      name: currencyCode,
    );
    
    return formatter.format(amount);
  }

  /// Format amount without currency symbol
  static String formatAmount(
    double amount, {
    String currencyCode = 'USD',
    int? decimalDigits,
  }) {
    return formatCurrency(
      amount,
      currencyCode: currencyCode,
      showSymbol: false,
      decimalDigits: decimalDigits,
    );
  }

  /// Get currency symbol
  static String getCurrencySymbol(String currencyCode) {
    return _currencySymbols[currencyCode] ?? currencyCode;
  }

  /// Get decimal digits for currency
  static int getDecimalDigits(String currencyCode) {
    return _decimalDigits[currencyCode] ?? 2;
  }

  /// Parse currency string to double
  static double? parseCurrency(String currencyString) {
    try {
      // Remove currency symbols and formatting
      final cleanString = currencyString
          .replaceAll(RegExp(r'[^\d.,]'), '')
          .replaceAll(',', '.');
      
      return double.tryParse(cleanString);
    } catch (e) {
      return null;
    }
  }

  /// Calculate total earnings
  static double calculateEarnings(double hours, double hourlyRate) {
    return hours * hourlyRate;
  }

  /// Format earnings with currency
  static String formatEarnings(
    double hours,
    double hourlyRate, {
    String currencyCode = 'USD',
  }) {
    final earnings = calculateEarnings(hours, hourlyRate);
    return formatCurrency(earnings, currencyCode: currencyCode);
  }

  /// Get supported currencies
  static List<String> getSupportedCurrencies() {
    return _currencySymbols.keys.toList()..sort();
  }

  /// Check if currency is supported
  static bool isSupportedCurrency(String currencyCode) {
    return _currencySymbols.containsKey(currencyCode);
  }

  /// Convert between currencies (placeholder for real conversion)
  static double convertCurrency(
    double amount,
    String fromCurrency,
    String toCurrency,
  ) {
    // TODO: Implement real currency conversion using API
    // For now, return same amount (1:1 conversion)
    return amount;
  }

  /// Format compact currency (e.g., $1K, $1M)
  static String formatCompactCurrency(
    double amount, {
    String currencyCode = 'USD',
  }) {
    final symbol = getCurrencySymbol(currencyCode);
    
    if (amount >= 1000000) {
      return '$symbol${(amount / 1000000).toStringAsFixed(1)}M';
    } else if (amount >= 1000) {
      return '$symbol${(amount / 1000).toStringAsFixed(1)}K';
    } else {
      return formatCurrency(amount, currencyCode: currencyCode);
    }
  }
}
