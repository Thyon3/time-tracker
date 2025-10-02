import 'dart:io';
import 'dart:convert';
import 'dart:typed_data';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

/// Utility class for file operations
class FileUtils {
  /// Get application documents directory
  static Future<Directory> getDocumentsDirectory() async {
    return await getApplicationDocumentsDirectory();
  }

  /// Get temporary directory
  static Future<Directory> getTempDirectory() async {
    return await getTemporaryDirectory();
  }

  /// Check if file exists
  static Future<bool> fileExists(String filePath) async {
    return await File(filePath).exists();
  }

  /// Check if directory exists
  static Future<bool> directoryExists(String dirPath) async {
    return await Directory(dirPath).exists();
  }

  /// Create directory if it doesn't exist
  static Future<Directory> createDirectory(String dirPath) async {
    final directory = Directory(dirPath);
    if (!await directory.exists()) {
      await directory.create(recursive: true);
    }
    return directory;
  }

  /// Write string to file
  static Future<File> writeStringToFile(
    String content,
    String filePath, {
    bool createDirectories = true,
  }) async {
    if (createDirectories) {
      await createDirectory(File(filePath).parent.path);
    }
    
    return await File(filePath).writeAsString(content);
  }

  /// Read string from file
  static Future<String> readStringFromFile(String filePath) async {
    try {
      return await File(filePath).readAsString();
    } catch (e) {
      throw Exception('Failed to read file: $e');
    }
  }

  /// Write JSON to file
  static Future<File> writeJsonToFile(
    Map<String, dynamic> jsonData,
    String filePath, {
    bool createDirectories = true,
  }) async {
    final jsonString = const JsonEncoder.withIndent('  ').convert(jsonData);
    return await writeStringToFile(jsonString, filePath, createDirectories: createDirectories);
  }

  /// Read JSON from file
  static Future<Map<String, dynamic>> readJsonFromFile(String filePath) async {
    try {
      final jsonString = await readStringFromFile(filePath);
      return json.decode(jsonString) as Map<String, dynamic>;
    } catch (e) {
      throw Exception('Failed to read JSON file: $e');
    }
  }

  /// Write bytes to file
  static Future<File> writeBytesToFile(
    Uint8List bytes,
    String filePath, {
    bool createDirectories = true,
  }) async {
    if (createDirectories) {
      await createDirectory(File(filePath).parent.path);
    }
    
    return await File(filePath).writeAsBytes(bytes);
  }

  /// Read bytes from file
  static Future<Uint8List> readBytesFromFile(String filePath) async {
    try {
      return await File(filePath).readAsBytes();
    } catch (e) {
      throw Exception('Failed to read file bytes: $e');
    }
  }

  /// Copy file
  static Future<File> copyFile(String sourcePath, String destinationPath) async {
    await createDirectory(File(destinationPath).parent.path);
    return await File(sourcePath).copy(destinationPath);
  }

  /// Move file
  static Future<File> moveFile(String sourcePath, String destinationPath) async {
    await createDirectory(File(destinationPath).parent.path);
    return await File(sourcePath).rename(destinationPath);
  }

  /// Delete file
  static Future<void> deleteFile(String filePath) async {
    try {
      await File(filePath).delete();
    } catch (e) {
      throw Exception('Failed to delete file: $e');
    }
  }

  /// Delete directory
  static Future<void> deleteDirectory(String dirPath, {bool recursive = false}) async {
    try {
      await Directory(dirPath).delete(recursive: recursive);
    } catch (e) {
      throw Exception('Failed to delete directory: $e');
    }
  }

  /// Get file size
  static Future<int> getFileSize(String filePath) async {
    try {
      final file = File(filePath);
      if (await file.exists()) {
        return await file.length();
      }
      return 0;
    } catch (e) {
      throw Exception('Failed to get file size: $e');
    }
  }

  /// Get directory size
  static Future<int> getDirectorySize(String dirPath) async {
    try {
      final directory = Directory(dirPath);
      if (!await directory.exists()) return 0;
      
      int totalSize = 0;
      await for (final entity in directory.list(recursive: true)) {
        if (entity is File) {
          totalSize += await entity.length();
        }
      }
      return totalSize;
    } catch (e) {
      throw Exception('Failed to get directory size: $e');
    }
  }

  /// Format file size to human readable string
  static String formatFileSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    if (bytes < 1024 * 1024 * 1024) return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
  }

  /// Get file extension
  static String getFileExtension(String filePath) {
    return filePath.split('.').last.toLowerCase();
  }

  /// Get file name without extension
  static String getFileName(String filePath) {
    return filePath.split('/').last.split('.').first;
  }

  /// Check if file is of given type
  static bool isFileType(String filePath, String extension) {
    return getFileExtension(filePath) == extension.toLowerCase();
  }

  /// Request storage permission
  static Future<bool> requestStoragePermission() async {
    if (Platform.isAndroid) {
      final status = await Permission.storage.request();
      return status.isGranted;
    }
    return true; // iOS doesn't need explicit storage permission for app directory
  }

  /// Clear temporary files
  static Future<void> clearTempFiles() async {
    try {
      final tempDir = await getTempDirectory();
      await for (final entity in tempDir.list()) {
        if (entity is File) {
          await entity.delete();
        }
      }
    } catch (e) {
      throw Exception('Failed to clear temp files: $e');
    }
  }

  /// Backup file
  static Future<File> backupFile(String filePath) async {
    final file = File(filePath);
    if (!await file.exists()) {
      throw Exception('File does not exist: $filePath');
    }
    
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final backupPath = '${filePath}.backup.$timestamp';
    
    return await copyFile(filePath, backupPath);
  }

  /// Get file creation date
  static Future<DateTime?> getFileCreationDate(String filePath) async {
    try {
      final file = File(filePath);
      if (await file.exists()) {
        final stat = await file.stat();
        return stat.modified;
      }
      return null;
    } catch (e) {
      throw Exception('Failed to get file creation date: $e');
    }
  }
}
