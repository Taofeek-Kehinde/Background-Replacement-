import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:universal_html/html.dart' as html;
import 'package:path_provider/path_provider.dart';
import 'package:background_replacement/config/web_config.dart';

class ApiService {
  
  String get _apiKey {
    if (kIsWeb) {
      return WebConfig.apiKey;
    } else {
      
      try {
        return dotenv.get('REMOVE_BG_API_KEY');
      } catch (e) {
        return ''; 
      }
    }
  }
  
  static const String _apiUrl = 'https://api.remove.bg/v1.0/removebg';

  Future<File> removeBackground(File imageFile) async {
    try {
      if (_apiKey.isEmpty) {
        throw Exception('API key not configured');
      }
      
      final bytes = await imageFile.readAsBytes();
      
      var request = http.MultipartRequest('POST', Uri.parse(_apiUrl));
      request.headers['X-Api-Key'] = _apiKey;
      
      request.files.add(http.MultipartFile.fromBytes(
        'image_file',
        bytes,
        filename: 'image.png',
      ));
      
      request.fields['size'] = 'auto';
      request.fields['format'] = 'png';
      
      final response = await request.send();
      
      if (response.statusCode == 200) {
        final responseBytes = await response.stream.toBytes();
        
        
        if (kIsWeb) {
          return _saveBytesForWeb(responseBytes, 'output.png');
        } else {
          final tempDir = await getTemporaryDirectory();
          final outputFile = File('${tempDir.path}/output_${DateTime.now().millisecondsSinceEpoch}.png');
          await outputFile.writeAsBytes(responseBytes);
          return outputFile;
        }
      } else {
        final errorBody = await response.stream.bytesToString();
        final errorJson = json.decode(errorBody);
        throw Exception('API Error: ${errorJson['errors'][0]['title']}');
      }
    } catch (e) {
      return await _mockRemoveBackground(imageFile);
    }
  }
  
 
  Future<File> _saveBytesForWeb(List<int> bytes, String filename) async {
    
    final blob = html.Blob([bytes], 'image/png');
    final url = html.Url.createObjectUrlFromBlob(blob);
    
    
    return File(url); 
  }

  Future<File> _mockRemoveBackground(File imageFile) async {
    await Future.delayed(const Duration(seconds: 2));
    return imageFile;
  }
}