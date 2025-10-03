import 'dart:math' as math;

/// Utility class for mathematical operations
class MathUtils {
  /// Round double to specified decimal places
  static double roundTo(double value, int places) {
    final factor = math.pow(10, places);
    return (value * factor).round() / factor;
  }

  /// Calculate percentage
  static double percentage(double part, double total) {
    if (total == 0) return 0.0;
    return (part / total) * 100;
  }

  /// Calculate percentage change
  static double percentageChange(double oldValue, double newValue) {
    if (oldValue == 0) return 0.0;
    return ((newValue - oldValue) / oldValue) * 100;
  }

  /// Clamp value between min and max
  static double clamp(double value, double min, double max) {
    return math.max(min, math.min(max, value));
  }

  /// Check if value is within range
  static bool isInRange(double value, double min, double max) {
    return value >= min && value <= max;
  }

  /// Calculate average of list of numbers
  static double average(List<double> numbers) {
    if (numbers.isEmpty) return 0.0;
    return numbers.reduce((a, b) => a + b) / numbers.length;
  }

  /// Calculate sum of list of numbers
  static double sum(List<double> numbers) {
    return numbers.reduce((a, b) => a + b);
  }

  /// Find minimum value in list
  static double min(List<double> numbers) {
    if (numbers.isEmpty) return 0.0;
    return numbers.reduce(math.min);
  }

  /// Find maximum value in list
  static double max(List<double> numbers) {
    if (numbers.isEmpty) return 0.0;
    return numbers.reduce(math.max);
  }

  /// Calculate median of list of numbers
  static double median(List<double> numbers) {
    if (numbers.isEmpty) return 0.0;
    
    final sorted = List<double>.from(numbers)..sort();
    final middle = sorted.length ~/ 2;
    
    if (sorted.length.isOdd) {
      return sorted[middle];
    } else {
      return (sorted[middle - 1] + sorted[middle]) / 2;
    }
  }

  /// Convert degrees to radians
  static double toRadians(double degrees) {
    return degrees * (math.pi / 180);
  }

  /// Convert radians to degrees
  static double toDegrees(double radians) {
    return radians * (180 / math.pi);
  }

  /// Calculate distance between two points
  static double distance(
    double x1, double y1,
    double x2, double y2,
  ) {
    return math.sqrt(math.pow(x2 - x1, 2) + math.pow(y2 - y1, 2));
  }

  /// Linear interpolation
  static double lerp(double a, double b, double t) {
    return a + (b - a) * t;
  }

  /// Map value from one range to another
  static double mapRange(
    double value,
    double fromMin, double fromMax,
    double toMin, double toMax,
  ) {
    final normalized = (value - fromMin) / (fromMax - fromMin);
    return lerp(toMin, toMax, normalized);
  }

  /// Check if number is even
  static bool isEven(int number) {
    return number % 2 == 0;
  }

  /// Check if number is odd
  static bool isOdd(int number) {
    return number % 2 != 0;
  }

  /// Check if number is prime
  static bool isPrime(int number) {
    if (number <= 1) return false;
    if (number <= 3) return true;
    if (number % 2 == 0 || number % 3 == 0) return false;
    
    for (var i = 5; i * i <= number; i += 6) {
      if (number % i == 0 || number % (i + 2) == 0) return false;
    }
    
    return true;
  }

  /// Calculate factorial
  static int factorial(int n) {
    if (n < 0) throw ArgumentError('Factorial is not defined for negative numbers');
    if (n == 0 || n == 1) return 1;
    
    var result = 1;
    for (var i = 2; i <= n; i++) {
      result *= i;
    }
    
    return result;
  }

  /// Calculate greatest common divisor
  static int gcd(int a, int b) {
    while (b != 0) {
      final temp = b;
      b = a % b;
      a = temp;
    }
    return a;
  }

  /// Calculate least common multiple
  static int lcm(int a, int b) {
    return (a * b).abs() ~/ gcd(a, b);
  }

  /// Generate random number in range
  static double randomInRange(double min, double max) {
    return min + math.Random().nextDouble() * (max - min);
  }

  /// Round up to nearest multiple
  static double roundUpToMultiple(double value, double multiple) {
    return (value / multiple).ceil() * multiple;
  }

  /// Round down to nearest multiple
  static double roundDownToMultiple(double value, double multiple) {
    return (value / multiple).floor() * multiple;
  }

  /// Calculate compound interest
  static double compoundInterest(
    double principal,
    double rate,
    int periods,
  ) {
    return principal * math.pow(1 + rate, periods);
  }

  /// Convert hours to decimal
  static double hoursToDecimal(int hours, int minutes) {
    return hours + (minutes / 60.0);
  }

  /// Convert decimal hours to hours and minutes
  static Map<String, int> decimalToHours(double decimalHours) {
    final hours = decimalHours.floor();
    final minutes = ((decimalHours - hours) * 60).round();
    
    return {
      'hours': hours,
      'minutes': minutes,
    };
  }
}
