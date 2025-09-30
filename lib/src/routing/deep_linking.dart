import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Deep linking service for handling incoming links
class DeepLinkingService {
  static const String _scheme = 'timetracker';
  
  /// Handle incoming deep link
  static Future<void> handleDeepLink(BuildContext context, String link) async {
    final uri = Uri.parse(link);
    
    if (uri.scheme == _scheme) {
      await _handleAppLink(context, uri);
    } else if (uri.scheme == 'https' && uri.host.contains('timetracker')) {
      await _handleWebLink(context, uri);
    }
  }
  
  static Future<void> _handleAppLink(BuildContext context, Uri uri) async {
    final path = uri.path;
    final queryParams = uri.queryParameters;
    
    switch (path) {
      case '/job':
        final jobId = queryParams['id'];
        if (jobId != null) {
          context.go('/job?id=$jobId');
        } else {
          context.go('/job');
        }
        break;
      case '/entry':
        final jobId = queryParams['jobId'];
        final entryId = queryParams['entryId'];
        context.go('/entry?jobId=$jobId&entryId=$entryId');
        break;
      case '/jobs':
        context.go('/jobs');
        break;
      case '/entries':
        context.go('/entries');
        break;
      default:
        context.go('/jobs');
    }
  }
  
  static Future<void> _handleWebLink(BuildContext context, Uri uri) async {
    // Handle web links similar to app links
    await _handleAppLink(context, uri);
  }
  
  /// Generate deep link for a job
  static String generateJobLink(String jobId) {
    return '$_scheme://job?id=$jobId';
  }
  
  /// Generate deep link for an entry
  static String generateEntryLink(String jobId, String entryId) {
    return '$_scheme://entry?jobId=$jobId&entryId=$entryId';
  }
}
