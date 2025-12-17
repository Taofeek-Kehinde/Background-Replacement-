import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:background_replacement/models/background_option.dart';
import 'package:background_replacement/widgets/image_picker_widget.dart';
import 'package:background_replacement/widgets/background_options_widget.dart';
import 'package:background_replacement/widgets/loading_overlay.dart';
import 'package:background_replacement/services/api_service.dart';
import 'package:background_replacement/utils/constants.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  File? _originalImage;
  File? _processedImage;
  String? _processedImageUrl;
  BackgroundOption _selectedBackground = backgroundOptions[0];
  bool _isProcessing = false;
  String? _errorMessage;
  bool _success = false;
  final ApiService _apiService = ApiService();

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    
    if (pickedFile != null) {
      setState(() {
        _originalImage = File(pickedFile.path);
        _processedImage = File(pickedFile.path);
        _processedImageUrl = null;
        _errorMessage = null;
        _success = false;
      });
    }
  }

  Future<void> _removeBackground() async {
    if (_originalImage == null) return;
    
    setState(() {
      _isProcessing = true;
      _errorMessage = null;
      _success = false;
    });

    try {
      final result = await _apiService.removeBackground(_originalImage!);
      
      setState(() {
        _processedImage = result;
        _processedImageUrl = null;
        _selectedBackground = backgroundOptions[0];
        _isProcessing = false;
        _success = true;
      });
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
        _isProcessing = false;
        _success = false;
      });
    }
  }

  Future<void> _changeBackground(BackgroundOption background) async {
    setState(() {
      _selectedBackground = background;
    });

    if (background.type == BackgroundType.transparent && _processedImage != null) {
      setState(() {
        _processedImageUrl = null;
      });
    } else if (_processedImage != null) {
      // Apply background (simulated for demo)
      setState(() {
        _processedImageUrl = background.value;
      });
    }
  }

  Future<void> _downloadImage() async {
    if (_processedImage == null && _processedImageUrl == null) return;
    
    // In real app, save to gallery or download
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Image saved to gallery'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _reset() {
    setState(() {
      _originalImage = null;
      _processedImage = null;
      _processedImageUrl = null;
      _selectedBackground = backgroundOptions[0];
      _errorMessage = null;
      _success = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🎨 Background Changer'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        elevation: 4,
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Upload Section
                ImagePickerWidget(
                  originalImage: _originalImage,
                  onImagePicked: _pickImage,
                ),
                
                const SizedBox(height: 20),
                
                // Action Buttons
                if (_originalImage != null) ...[
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: _isProcessing ? null : _removeBackground,
                          icon: const Icon(Icons.auto_fix_high),
                          label: const Text('Remove Background'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _reset,
                          icon: const Icon(Icons.restart_alt),
                          label: const Text('Reset'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Error/Success Messages
                  if (_errorMessage != null)
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.red[50],
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.red),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.error, color: Colors.red),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              _errorMessage!,
                              style: const TextStyle(color: Colors.red),
                            ),
                          ),
                        ],
                      ),
                    ),
                  
                  if (_success)
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.green[50],
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.green),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.check_circle, color: Colors.green),
                          const SizedBox(width: 12),
                          const Expanded(
                            child: Text(
                              'Background removed successfully!',
                              style: TextStyle(color: Colors.green),
                            ),
                          ),
                        ],
                      ),
                    ),
                  
                  const SizedBox(height: 24),
                  
                  // Image Preview
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.2),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Preview',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          height: 300,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: _selectedBackground.type == BackgroundType.transparent
                                ? const Color(0xFFE5E5E5)
                                : _selectedBackground.type == BackgroundType.color
                                    ? _getColorFromString(_selectedBackground.value)
                                    : null,
                            image: _selectedBackground.type == BackgroundType.image
                                ? DecorationImage(
                                    image: NetworkImage(_selectedBackground.value),
                                    fit: BoxFit.cover,
                                  )
                                : null,
                          ),
                          child: _processedImage != null
                              ? ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.file(
                                    _processedImage!,
                                    fit: BoxFit.contain,
                                  ),
                                )
                              : Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.image,
                                        size: 64,
                                        color: Colors.grey[400],
                                      ),
                                      const SizedBox(height: 12),
                                      const Text(
                                        'No image selected',
                                        style: TextStyle(color: Colors.grey),
                                      ),
                                    ],
                                  ),
                                ),
                        ),
                        
                        if (_processedImage != null || _processedImageUrl != null) ...[
                          const SizedBox(height: 16),
                          ElevatedButton.icon(
                            onPressed: _downloadImage,
                            icon: const Icon(Icons.download),
                            label: const Text('Download Image'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              foregroundColor: Colors.white,
                              minimumSize: const Size.fromHeight(50),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Background Options
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.2),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Choose Background',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _processedImage != null
                              ? 'Select a background to replace the removed one'
                              : 'Remove the background first to enable background replacement',
                          style: TextStyle(
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(height: 16),
                        BackgroundOptionsWidget(
                          selectedBackground: _selectedBackground,
                          onBackgroundSelected: _changeBackground,
                          disabled: _processedImage == null,
                        ),
                      ],
                    ),
                  ),
                  
                  // API Info
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.blue[50],
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.blue[100]!),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '📝 Using Remove.bg API',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          '• 50 free credits per month\n• Professional background removal\n• Fast AI processing',
                          style: TextStyle(color: Colors.blueGrey),
                        ),
                      ],
                    ),
                  ),
                ],
                
                const SizedBox(height: 40),
              ],
            ),
          ),
          
          // Loading Overlay
          if (_isProcessing) const LoadingOverlay(),
        ],
      ),
    );
  }
  
  Color _getColorFromString(String colorString) {
    try {
      return Color(int.parse(colorString.replaceFirst('#', '0xFF')));
    } catch (e) {
      return Colors.white;
    }
  }
}