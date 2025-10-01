import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Asset manager for centralized asset access
class AssetManager {
  // SVG assets
  static const String timeTrackingSvg = 'assets/time-tracking.svg';
  static const String logoSvg = 'assets/images/logo.svg';
  
  // Image assets
  static const String logoPng = 'assets/images/logo.png';
  
  // Load SVG asset
  static Future<SvgPicture> loadSvg(String assetPath) {
    return SvgPicture.asset(assetPath);
  }
  
  // Load image asset
  static Future<Image> loadImage(String assetPath) {
    return Image.asset(assetPath);
  }
  
  // Get asset path helper
  static String getAssetPath(String assetName, {String? subfolder}) {
    if (subfolder != null) {
      return 'assets/$subfolder/$assetName';
    }
    return 'assets/$assetName';
  }
  
  // Preload critical assets
  static Future<void> preloadAssets() async {
    try {
      await Future.wait([
        precacheImage(AssetImage(logoPng),),
        precachePicture(ExactAssetPicture(SvgPicture.svgStringBuilder, timeTrackingSvg),),
      ]);
    } catch (e) {
      // Handle asset loading errors gracefully
      print('Asset preloading error: $e');
    }
  }
}

/// Asset constants for easy access
class AppAssets {
  static const String timeTrackingIcon = AssetManager.timeTrackingSvg;
  static const String appLogo = AssetManager.logoPng;
}
