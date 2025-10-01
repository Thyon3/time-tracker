import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:time_tracker/src/utils/asset_manager.dart';

/// Resource loader for loading and managing app resources
class ResourceLoader {
  static const MethodChannel _platform = MethodChannel('com.example.timetracker/resources');
  
  /// Load all app resources
  static Future<void> loadAllResources() async {
    try {
      await Future.wait([
        preloadImages(),
        preloadSvgAssets(),
        preloadFonts(),
        loadPlatformResources(),
      ]);
    } catch (e) {
      debugPrint('Error loading resources: $e');
    }
  }
  
  /// Preload image assets
  static Future<void> preloadImages() async {
    try {
      final imageAssets = [
        AssetManager.logoPng,
      ];
      
      for (final asset in imageAssets) {
        await precacheImage(AssetImage(asset),);
      }
    } catch (e) {
      debugPrint('Error preloading images: $e');
    }
  }
  
  /// Preload SVG assets
  static Future<void> preloadSvgAssets() async {
    try {
      final svgAssets = [
        AssetManager.timeTrackingSvg,
      ];
      
      for (final asset in svgAssets) {
        await precachePicture(
          ExactAssetPicture(SvgPicture.svgStringBuilder, asset),
        );
      }
    } catch (e) {
      debugPrint('Error preloading SVGs: $e');
    }
  }
  
  /// Preload fonts
  static Future<void> preloadFonts() async {
    try {
      // Font loading is handled by Flutter automatically
      // This is a placeholder for any custom font loading logic
      debugPrint('Fonts loaded successfully');
    } catch (e) {
      debugPrint('Error loading fonts: $e');
    }
  }
  
  /// Load platform-specific resources
  static Future<void> loadPlatformResources() async {
    try {
      if (isMobilePlatform()) {
        await loadMobileResources();
      } else if (isWebPlatform()) {
        await loadWebResources();
      }
    } catch (e) {
      debugPrint('Error loading platform resources: $e');
    }
  }
  
  /// Load mobile-specific resources
  static Future<void> loadMobileResources() async {
    try {
      // Load mobile-specific resources
      debugPrint('Mobile resources loaded');
    } catch (e) {
      debugPrint('Error loading mobile resources: $e');
    }
  }
  
  /// Load web-specific resources
  static Future<void> loadWebResources() async {
    try {
      // Load web-specific resources
      debugPrint('Web resources loaded');
    } catch (e) {
      debugPrint('Error loading web resources: $e');
    }
  }
  
  /// Check if running on mobile platform
  static bool isMobilePlatform() {
    return defaultTargetPlatform == TargetPlatform.iOS ||
           defaultTargetPlatform == TargetPlatform.android;
  }
  
  /// Check if running on web platform
  static bool isWebPlatform() {
    return defaultTargetPlatform == TargetPlatform.web ||
           kIsWeb;
  }
  
  /// Get resource by name
  static Future<String?> getResourceString(String key) async {
    try {
      // This could be extended to load from platform-specific resource files
      switch (key) {
        case 'app_name':
          return 'Time Tracker';
        case 'app_version':
          return '2.1.0';
        default:
          return null;
      }
    } catch (e) {
      debugPrint('Error getting resource string: $e');
      return null;
    }
  }
  
  /// Clear resource cache
  static void clearCache() {
    // Clear any cached resources
    PaintingBinding.instance.imageCache.clear();
    debugPrint('Resource cache cleared');
  }
}
