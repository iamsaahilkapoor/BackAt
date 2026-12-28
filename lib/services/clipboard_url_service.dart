import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

class ClipboardUrlService {
  const ClipboardUrlService._();

  static Future<void> copyText(String text) async {
    await Clipboard.setData(ClipboardData(text: text));
  }

  static Future<bool> openServiceUrl(String rawUrl) async {
    final trimmed = rawUrl.trim();
    if (trimmed.isEmpty) return false;
    final uri = Uri.tryParse(trimmed);
    if (uri == null || (!uri.hasScheme)) return false;
    return launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}
