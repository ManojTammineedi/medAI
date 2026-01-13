import 'package:flutter/services.dart';

class NativeBridge {
  static const MethodChannel _channel = MethodChannel('com.medai.sentinel/llm');

  static Future<void> load(String modelPath) async {
    try {
      // In a real app, this calls C++ via JNI/FFI
      await _channel.invokeMethod('loadModel', {'path': modelPath});
    } on PlatformException catch (_) {
      // Mocking success for now as native side isn't implemented
      // print("Native load failed (expected in prototype): $e");
    }
  }

  static Future<void> unload() async {
    try {
      await _channel.invokeMethod('unloadModel');
    } on PlatformException catch (_) {
      // Mocking success
    }
  }

  static Future<String> generate(String prompt) async {
    try {
      final String? result = await _channel.invokeMethod('generate', {'prompt': prompt});
      return result ?? "Error: No response from native side.";
    } on PlatformException catch (e) {
      return "Error: Native Bridge failed - ${e.message}";
    }
  }
}
