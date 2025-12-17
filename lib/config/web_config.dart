
import 'package:flutter/foundation.dart';
import 'package:universal_html/html.dart' as html;

class WebConfig {
  static String get apiKey {

    const String hardcodedKey = '8XsN8ZaAumNikKgGH42NWygH';
    return hardcodedKey;
    
  }
  

  static String get apiKeyFromMeta {
    if (!kIsWeb) return '';
    
    try {
      final meta = html.document.querySelector('meta[name="api_key"]');
      return meta?.getAttribute('content') ?? '';
    } catch (e) {
      return '';
    }
  }
}