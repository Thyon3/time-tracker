import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:time_tracker/src/utils/logger.dart';

/// Service for managing app themes and appearance
class ThemeService {
  static final ThemeService _instance = ThemeService._internal();
  factory ThemeService() => _instance;
  ThemeService._internal();

  static const String _themeKey = 'app_theme';
  static const String _colorSchemeKey = 'color_scheme';
  static const String _customThemeKey = 'custom_theme';
  static const String _fontFamilyKey = 'font_family';
  static const String _fontSizeKey = 'font_size';
  static const String _borderRadiusKey = 'border_radius';

  ThemeMode _themeMode = ThemeMode.system;
  ColorScheme _colorScheme = ColorScheme.blue;
  CustomThemeSettings _customSettings = const CustomThemeSettings();
  String _fontFamily = 'System Default';
  double _fontSize = 14.0;
  double _borderRadius = 8.0;

  final StreamController<ThemeChangeEvent> _eventController = 
      StreamController<ThemeChangeEvent>.broadcast();
  
  Stream<ThemeChangeEvent> get themeChanges => _eventController.stream;

  /// Initialize theme service
  Future<void> initialize() async {
    try {
      Logger.info('Initializing theme service');
      
      await _loadSavedSettings();
      
      Logger.info('Theme service initialized');
    } catch (e) {
      Logger.error('Failed to initialize theme service', error: e);
    }
  }

  /// Get current theme mode
  ThemeMode get themeMode => _themeMode;

  /// Get current color scheme
  ColorScheme get colorScheme => _colorScheme;

  /// Get custom theme settings
  CustomThemeSettings get customSettings => _customSettings;

  /// Get font family
  String get fontFamily => _fontFamily;

  /// Get font size
  double get fontSize => _fontSize;

  /// Get border radius
  double get borderRadius => _borderRadius;

  /// Set theme mode
  Future<void> setThemeMode(ThemeMode mode) async {
    try {
      _themeMode = mode;
      await _saveThemeMode();
      
      _emitEvent(ThemeChangeEvent(
        type: ThemeChangeType.themeMode,
        oldValue: null,
        newValue: mode,
      ));
      
      Logger.info('Theme mode changed to: $mode');
    } catch (e) {
      Logger.error('Failed to set theme mode', error: e);
    }
  }

  /// Set color scheme
  Future<void> setColorScheme(ColorScheme scheme) async {
    try {
      final oldScheme = _colorScheme;
      _colorScheme = scheme;
      await _saveColorScheme();
      
      _emitEvent(ThemeChangeEvent(
        type: ThemeChangeType.colorScheme,
        oldValue: oldScheme,
        newValue: scheme,
      ));
      
      Logger.info('Color scheme changed to: ${scheme.name}');
    } catch (e) {
      Logger.error('Failed to set color scheme', error: e);
    }
  }

  /// Set custom theme settings
  Future<void> setCustomSettings(CustomThemeSettings settings) async {
    try {
      final oldSettings = _customSettings;
      _customSettings = settings;
      await _saveCustomSettings();
      
      _emitEvent(ThemeChangeEvent(
        type: ThemeChangeType.customSettings,
        oldValue: oldSettings,
        newValue: settings,
      ));
      
      Logger.info('Custom settings updated');
    } catch (e) {
      Logger.error('Failed to set custom settings', error: e);
    }
  }

  /// Set font family
  Future<void> setFontFamily(String fontFamily) async {
    try {
      final oldFontFamily = _fontFamily;
      _fontFamily = fontFamily;
      await _saveFontFamily();
      
      _emitEvent(ThemeChangeEvent(
        type: ThemeChangeType.fontFamily,
        oldValue: oldFontFamily,
        newValue: fontFamily,
      ));
      
      Logger.info('Font family changed to: $fontFamily');
    } catch (e) {
      Logger.error('Failed to set font family', error: e);
    }
  }

  /// Set font size
  Future<void> setFontSize(double fontSize) async {
    try {
      final oldFontSize = _fontSize;
      _fontSize = fontSize.clamp(12.0, 20.0);
      await _saveFontSize();
      
      _emitEvent(ThemeChangeEvent(
        type: ThemeChangeType.fontSize,
        oldValue: oldFontSize,
        newValue: _fontSize,
      ));
      
      Logger.info('Font size changed to: $_fontSize');
    } catch (e) {
      Logger.error('Failed to set font size', error: e);
    }
  }

  /// Set border radius
  Future<void> setBorderRadius(double radius) async {
    try {
      final oldRadius = _borderRadius;
      _borderRadius = radius.clamp(0.0, 20.0);
      await _saveBorderRadius();
      
      _emitEvent(ThemeChangeEvent(
        type: ThemeChangeType.borderRadius,
        oldValue: oldRadius,
        newValue: _borderRadius,
      ));
      
      Logger.info('Border radius changed to: $_borderRadius');
    } catch (e) {
      Logger.error('Failed to set border radius', error: e);
    }
  }

  /// Create ThemeData based on current settings
  ThemeData createThemeData({bool isDark = false}) {
    final baseTheme = isDark ? ThemeData.dark() : ThemeData.light();
    
    return baseTheme.copyWith(
      colorScheme: _createColorScheme(isDark: isDark),
      fontFamily: _fontFamily == 'System Default' ? null : _fontFamily,
      textTheme: _createTextTheme(baseTheme.textTheme),
      elevatedButtonTheme: _createElevatedButtonTheme(),
      outlinedButtonTheme: _createOutlinedButtonTheme(),
      textButtonTheme: _createTextButtonTheme(),
      cardTheme: _createCardTheme(),
      inputDecorationTheme: _createInputDecorationTheme(),
      appBarTheme: _createAppBarTheme(isDark: isDark),
    );
  }

  /// Get available color schemes
  List<ColorScheme> getAvailableColorSchemes() {
    return [
      ColorScheme.blue,
      ColorScheme.green,
      ColorScheme.purple,
      ColorScheme.orange,
      ColorScheme.red,
      ColorScheme.teal,
      ColorScheme.indigo,
      ColorScheme.pink,
      ColorScheme.amber,
      ColorScheme.cyan,
    ];
  }

  /// Get available font families
  List<String> getAvailableFontFamilies() {
    return [
      'System Default',
      'Roboto',
      'Open Sans',
      'Lato',
      'Montserrat',
      'Poppins',
      'Nunito',
      'Raleway',
      'Oswald',
      'Playfair Display',
    ];
  }

  /// Reset to defaults
  Future<void> resetToDefaults() async {
    try {
      _themeMode = ThemeMode.system;
      _colorScheme = ColorScheme.blue;
      _customSettings = const CustomThemeSettings();
      _fontFamily = 'System Default';
      _fontSize = 14.0;
      _borderRadius = 8.0;

      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_themeKey);
      await prefs.remove(_colorSchemeKey);
      await prefs.remove(_customThemeKey);
      await prefs.remove(_fontFamilyKey);
      await prefs.remove(_fontSizeKey);
      await prefs.remove(_borderRadiusKey);

      _emitEvent(ThemeChangeEvent(
        type: ThemeChangeType.reset,
        oldValue: null,
        newValue: null,
      ));

      Logger.info('Theme settings reset to defaults');
    } catch (e) {
      Logger.error('Failed to reset theme settings', error: e);
    }
  }

  /// Export theme settings
  Map<String, dynamic> exportSettings() {
    return {
      'themeMode': _themeMode.toString(),
      'colorScheme': _colorScheme.name,
      'customSettings': _customSettings.toJson(),
      'fontFamily': _fontFamily,
      'fontSize': _fontSize,
      'borderRadius': _borderRadius,
    };
  }

  /// Import theme settings
  Future<bool> importSettings(Map<String, dynamic> settings) async {
    try {
      if (settings.containsKey('themeMode')) {
        final modeString = settings['themeMode'] as String;
        _themeMode = _parseThemeMode(modeString);
      }

      if (settings.containsKey('colorScheme')) {
        final schemeName = settings['colorScheme'] as String;
        _colorScheme = _parseColorScheme(schemeName);
      }

      if (settings.containsKey('customSettings')) {
        _customSettings = CustomThemeSettings.fromJson(settings['customSettings']);
      }

      if (settings.containsKey('fontFamily')) {
        _fontFamily = settings['fontFamily'] as String;
      }

      if (settings.containsKey('fontSize')) {
        _fontSize = (settings['fontSize'] as num).toDouble();
      }

      if (settings.containsKey('borderRadius')) {
        _borderRadius = (settings['borderRadius'] as num).toDouble();
      }

      // Save all settings
      await _saveAllSettings();

      _emitEvent(ThemeChangeEvent(
        type: ThemeChangeType.imported,
        oldValue: null,
        newValue: settings,
      ));

      Logger.info('Theme settings imported successfully');
      return true;
    } catch (e) {
      Logger.error('Failed to import theme settings', error: e);
      return false;
    }
  }

  /// Load saved settings
  Future<void> _loadSavedSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      
      _themeMode = _parseThemeMode(prefs.getString(_themeKey) ?? 'system');
      _colorScheme = _parseColorScheme(prefs.getString(_colorSchemeKey) ?? 'blue');
      
      final customSettingsJson = prefs.getString(_customThemeKey);
      if (customSettingsJson != null) {
        _customSettings = CustomThemeSettings.fromJson(customSettingsJson);
      }
      
      _fontFamily = prefs.getString(_fontFamilyKey) ?? 'System Default';
      _fontSize = prefs.getDouble(_fontSizeKey) ?? 14.0;
      _borderRadius = prefs.getDouble(_borderRadiusKey) ?? 8.0;
      
      Logger.info('Theme settings loaded successfully');
    } catch (e) {
      Logger.error('Failed to load theme settings', error: e);
    }
  }

  /// Save theme mode
  Future<void> _saveThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_themeKey, _themeMode.toString());
  }

  /// Save color scheme
  Future<void> _saveColorScheme() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_colorSchemeKey, _colorScheme.name);
  }

  /// Save custom settings
  Future<void> _saveCustomSettings() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_customThemeKey, _customSettings.toJson());
  }

  /// Save font family
  Future<void> _saveFontFamily() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_fontFamilyKey, _fontFamily);
  }

  /// Save font size
  Future<void> _saveFontSize() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_fontSizeKey, _fontSize);
  }

  /// Save border radius
  Future<void> _saveBorderRadius() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_borderRadiusKey, _borderRadius);
  }

  /// Save all settings
  Future<void> _saveAllSettings() async {
    await _saveThemeMode();
    await _saveColorScheme();
    await _saveCustomSettings();
    await _saveFontFamily();
    await _saveFontSize();
    await _saveBorderRadius();
  }

  /// Create color scheme
  ColorScheme _createColorScheme({required bool isDark}) {
    switch (_colorScheme) {
      case ColorScheme.blue:
        return isDark 
            ? ColorScheme.fromSeed(seedColor: Colors.blue, brightness: Brightness.dark)
            : ColorScheme.fromSeed(seedColor: Colors.blue);
      case ColorScheme.green:
        return isDark 
            ? ColorScheme.fromSeed(seedColor: Colors.green, brightness: Brightness.dark)
            : ColorScheme.fromSeed(seedColor: Colors.green);
      case ColorScheme.purple:
        return isDark 
            ? ColorScheme.fromSeed(seedColor: Colors.purple, brightness: Brightness.dark)
            : ColorScheme.fromSeed(seedColor: Colors.purple);
      case ColorScheme.orange:
        return isDark 
            ? ColorScheme.fromSeed(seedColor: Colors.orange, brightness: Brightness.dark)
            : ColorScheme.fromSeed(seedColor: Colors.orange);
      case ColorScheme.red:
        return isDark 
            ? ColorScheme.fromSeed(seedColor: Colors.red, brightness: Brightness.dark)
            : ColorScheme.fromSeed(seedColor: Colors.red);
      case ColorScheme.teal:
        return isDark 
            ? ColorScheme.fromSeed(seedColor: Colors.teal, brightness: Brightness.dark)
            : ColorScheme.fromSeed(seedColor: Colors.teal);
      default:
        return isDark 
            ? ColorScheme.fromSeed(seedColor: Colors.blue, brightness: Brightness.dark)
            : ColorScheme.fromSeed(seedColor: Colors.blue);
    }
  }

  /// Create text theme
  TextTheme _createTextTheme(TextTheme baseTheme) {
    return baseTheme.copyWith(
      displayLarge: baseTheme.displayLarge?.copyWith(fontSize: _fontSize + 16),
      displayMedium: baseTheme.displayMedium?.copyWith(fontSize: _fontSize + 14),
      displaySmall: baseTheme.displaySmall?.copyWith(fontSize: _fontSize + 12),
      headlineLarge: baseTheme.headlineLarge?.copyWith(fontSize: _fontSize + 10),
      headlineMedium: baseTheme.headlineMedium?.copyWith(fontSize: _fontSize + 8),
      headlineSmall: baseTheme.headlineSmall?.copyWith(fontSize: _fontSize + 6),
      titleLarge: baseTheme.titleLarge?.copyWith(fontSize: _fontSize + 4),
      titleMedium: baseTheme.titleMedium?.copyWith(fontSize: _fontSize + 2),
      titleSmall: baseTheme.titleSmall?.copyWith(fontSize: _fontSize),
      bodyLarge: baseTheme.bodyLarge?.copyWith(fontSize: _fontSize),
      bodyMedium: baseTheme.bodyMedium?.copyWith(fontSize: _fontSize - 1),
      bodySmall: baseTheme.bodySmall?.copyWith(fontSize: _fontSize - 2),
    );
  }

  /// Create elevated button theme
  ElevatedButtonThemeData _createElevatedButtonTheme() {
    return ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_borderRadius),
        ),
      ),
    );
  }

  /// Create outlined button theme
  OutlinedButtonThemeData _createOutlinedButtonTheme() {
    return OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_borderRadius),
        ),
      ),
    );
  }

  /// Create text button theme
  TextButtonThemeData _createTextButtonTheme() {
    return TextButtonThemeData(
      style: TextButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_borderRadius),
        ),
      ),
    );
  }

  /// Create card theme
  CardTheme _createCardTheme() {
    return CardTheme(
      elevation: _customSettings.cardElevation,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(_borderRadius),
      ),
    );
  }

  /// Create input decoration theme
  InputDecorationTheme _createInputDecorationTheme() {
    return InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(_borderRadius),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(_borderRadius),
      ),
    );
  }

  /// Create app bar theme
  AppBarTheme _createAppBarTheme({required bool isDark}) {
    return AppBarTheme(
      elevation: _customSettings.appBarElevation,
      centerTitle: true,
      backgroundColor: isDark ? Colors.grey[900] : Colors.white,
    );
  }

  /// Parse theme mode from string
  ThemeMode _parseThemeMode(String modeString) {
    switch (modeString) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  /// Parse color scheme from string
  ColorScheme _parseColorScheme(String schemeName) {
    switch (schemeName) {
      case 'blue':
        return ColorScheme.blue;
      case 'green':
        return ColorScheme.green;
      case 'purple':
        return ColorScheme.purple;
      case 'orange':
        return ColorScheme.orange;
      case 'red':
        return ColorScheme.red;
      case 'teal':
        return ColorScheme.teal;
      default:
        return ColorScheme.blue;
    }
  }

  /// Emit theme change event
  void _emitEvent(ThemeChangeEvent event) {
    _eventController.add(event);
  }

  /// Dispose service
  void dispose() {
    Logger.info('Disposing theme service');
    _eventController.close();
    Logger.info('Theme service disposed');
  }
}

/// Custom theme settings
class CustomThemeSettings {
  const CustomThemeSettings({
    this.enableAnimations = true,
    this.highContrast = false,
    this.cardElevation = 2.0,
    this.appBarElevation = 4.0,
    this.useSystemFont = true,
    this.adjustFontWeight = false,
    this.letterSpacing = 0.0,
  });

  final bool enableAnimations;
  final bool highContrast;
  final double cardElevation;
  final double appBarElevation;
  final bool useSystemFont;
  final bool adjustFontWeight;
  final double letterSpacing;

  CustomThemeSettings copyWith({
    bool? enableAnimations,
    bool? highContrast,
    double? cardElevation,
    double? appBarElevation,
    bool? useSystemFont,
    bool? adjustFontWeight,
    double? letterSpacing,
  }) {
    return CustomThemeSettings(
      enableAnimations: enableAnimations ?? this.enableAnimations,
      highContrast: highContrast ?? this.highContrast,
      cardElevation: cardElevation ?? this.cardElevation,
      appBarElevation: appBarElevation ?? this.appBarElevation,
      useSystemFont: useSystemFont ?? this.useSystemFont,
      adjustFontWeight: adjustFontWeight ?? this.adjustFontWeight,
      letterSpacing: letterSpacing ?? this.letterSpacing,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'enableAnimations': enableAnimations,
      'highContrast': highContrast,
      'cardElevation': cardElevation,
      'appBarElevation': appBarElevation,
      'useSystemFont': useSystemFont,
      'adjustFontWeight': adjustFontWeight,
      'letterSpacing': letterSpacing,
    };
  }

  factory CustomThemeSettings.fromJson(Map<String, dynamic> json) {
    return CustomThemeSettings(
      enableAnimations: json['enableAnimations'] ?? true,
      highContrast: json['highContrast'] ?? false,
      cardElevation: (json['cardElevation'] as num?)?.toDouble() ?? 2.0,
      appBarElevation: (json['appBarElevation'] as num?)?.toDouble() ?? 4.0,
      useSystemFont: json['useSystemFont'] ?? true,
      adjustFontWeight: json['adjustFontWeight'] ?? false,
      letterSpacing: (json['letterSpacing'] as num?)?.toDouble() ?? 0.0,
    );
  }
}

/// Color scheme enum
enum ColorScheme {
  blue,
  green,
  purple,
  orange,
  red,
  teal,
  indigo,
  pink,
  amber,
  cyan,
}

/// Theme change event
class ThemeChangeEvent {
  const ThemeChangeEvent({
    required this.type,
    required this.oldValue,
    required this.newValue,
  });

  final ThemeChangeType type;
  final dynamic oldValue;
  final dynamic newValue;
}

/// Theme change type enum
enum ThemeChangeType {
  themeMode,
  colorScheme,
  customSettings,
  fontFamily,
  fontSize,
  borderRadius,
  reset,
  imported,
}
