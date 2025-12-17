import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'config/web_config.dart'; 
import 'screens/home_screen.dart'; 

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  
 
  if (kIsWeb) {
    runApp(const MyApp());
  } else {
    
    _loadEnvForMobile();
  }
}

Future<void> _loadEnvForMobile() async {
  try {
    await dotenv.load(fileName: ".env");
    runApp(const MyApp());
  } catch (e) {
    print('Error loading .env: $e');
    runApp(const MyApp()); 
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Background Changer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Inter',
        useMaterial3: true,
      ),
      home: HomeScreen(),
    );
  }
}