import 'dart:io';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

class OcrService {
  static final OcrService _instance = OcrService._internal();
  factory OcrService() => _instance;
  OcrService._internal();

  final ImagePicker _picker = ImagePicker();
  final TextRecognizer _textRecognizer = TextRecognizer();

  /// Check and request camera permission
  Future<bool> _checkCameraPermission() async {
    try {
      final status = await Permission.camera.status;
      
      if (status.isGranted) {
        return true;
      }
      
      if (status.isDenied) {
        final result = await Permission.camera.request();
        return result.isGranted;
      }
      
      if (status.isPermanentlyDenied) {
        // User has permanently denied permission
        // Need to open app settings
        return false;
      }
      
      return false;
    } catch (e) {
      print('Error checking camera permission: $e');
      return false;
    }
  }

  /// Capture image from camera and extract numeric values
  Future<String?> captureAndExtractNumber() async {
    try {
      // Check camera permission first
      final hasPermission = await _checkCameraPermission();
      
      if (!hasPermission) {
        print('Camera permission denied');
        throw Exception('Camera permission is required. Please enable it in Settings.');
      }

      print('Opening camera...');
      
      // Capture image from camera
      final XFile? image = await _picker.pickImage(
        source: ImageSource.camera,
        preferredCameraDevice: CameraDevice.rear,
        imageQuality: 100,
        maxWidth: 1920,
        maxHeight: 1080,
      );

      if (image == null) {
        print('No image captured - user cancelled');
        return null;
      }

      print('Image captured: ${image.path}');

      // Process the image
      final inputImage = InputImage.fromFilePath(image.path);
      print('Processing image with OCR...');
      
      final RecognizedText recognizedText = await _textRecognizer.processImage(inputImage);
      print('OCR completed. Blocks found: ${recognizedText.blocks.length}');

      // Extract numbers from recognized text
      final extractedNumber = _extractNumberFromText(recognizedText);
      print('Extracted number: $extractedNumber');

      // Clean up
      try {
        await File(image.path).delete();
        print('Temporary image deleted');
      } catch (e) {
        print('Error deleting temp image: $e');
      }

      return extractedNumber;
    } catch (e) {
      print('Error in OCR: $e');
      rethrow; // Re-throw to show error message to user
    }
  }

  /// Extract the most likely numeric value from recognized text
  String? _extractNumberFromText(RecognizedText recognizedText) {
    List<double> numbers = [];
    List<String> allText = [];

    // Extract all numbers from the text
    for (TextBlock block in recognizedText.blocks) {
      for (TextLine line in block.lines) {
        final text = line.text;
        allText.add(text);
        print('OCR Line: $text');
        
        // Try to extract numbers from the line
        final numberMatches = RegExp(r'\d+\.?\d*').allMatches(text);
        
        for (final match in numberMatches) {
          final numberStr = match.group(0);
          if (numberStr != null) {
            final number = double.tryParse(numberStr);
            if (number != null) {
              numbers.add(number);
              print('Found number: $number');
            }
          }
        }
      }
    }

    print('Total text lines: ${allText.length}');
    print('Total numbers found: ${numbers.length}');

    if (numbers.isEmpty) {
      print('No numbers detected in image');
      return null;
    }

    // For gauge reading, we typically want the largest number
    // or the most prominent one (usually in the center)
    // For simplicity, we'll return the largest reasonable number
    numbers.sort((a, b) => b.compareTo(a));
    
    print('Numbers sorted: $numbers');
    
    // Filter out unreasonably large numbers (likely scale markers)
    // and return the most likely gauge reading
    for (final number in numbers) {
      if (number > 0 && number < 100000) {
        final result = number.toStringAsFixed(number.truncateToDouble() == number ? 0 : 1);
        print('Selected number: $result');
        return result;
      }
    }

    final result = numbers.first.toStringAsFixed(
      numbers.first.truncateToDouble() == numbers.first ? 0 : 1
    );
    print('Fallback to first number: $result');
    return result;
  }

  /// Pick image from gallery and extract numeric values
  Future<String?> pickImageAndExtractNumber() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 100,
      );

      if (image == null) {
        return null;
      }

      final inputImage = InputImage.fromFilePath(image.path);
      final RecognizedText recognizedText = await _textRecognizer.processImage(inputImage);

      return _extractNumberFromText(recognizedText);
    } catch (e) {
      print('Error in OCR: $e');
      rethrow;
    }
  }

  /// Open app settings for permission management
  Future<void> openAppSettings() async {
    await openAppSettings();
  }

  /// Dispose resources
  void dispose() {
    _textRecognizer.close();
  }
}
