// import 'package:flutter_llama/flutter_llama.dart'; // Removed due to build breakage
import 'package:path_provider/path_provider.dart';
import 'package:mobile_app/core/constants/app_constants.dart';
import 'dart:io';
import 'dart:async';

class LLMService {
  static final LLMService _instance = LLMService._internal();
  factory LLMService() => _instance;
  LLMService._internal();

  bool _isLoaded = false;
  // Always simulation for now
  final bool _useSimulation = true;
  
  Future<String> get _modelPath async {
    final directory = await getApplicationSupportDirectory();
    return '${directory.path}/models/${AppConstants.modelFileName}';
  }

  Future<void> loadModel() async {
    if (_isLoaded) return;
    
    // Check if model file exists (even if we don't use it for inference yet)
    // This allows the download flow to work and look real.
    final path = await _modelPath;
    final file = File(path);
    if (await file.exists()) {
       print("[LLMService] Model file found at: $path");
    } else {
       print("[LLMService] Model file missing (Download required for verification)");
    }
    
    // Simulate loading delay
    await Future.delayed(Duration(seconds: 2));
    _isLoaded = true;
    print("[LLMService] Simulation Engine Loaded.");
  }

  Future<String> generateResponse(String prompt) async {
    if (!_isLoaded) await loadModel();
    // Pure simulation
    return _generateSimulatedResponse(prompt);
  }

  Future<String> _generateSimulatedResponse(String prompt) async {
    await Future.delayed(Duration(milliseconds: 1500)); // Latency
    
    final p = prompt.toLowerCase();
    
    if (p.contains('headache') || p.contains('migraine')) {
      return "Sentinel AI: Headache management involves hydration, rest, and stress reduction. If pain is severe or sudden, seek medical advice.";
    } 
    if (p.contains('fever') || p.contains('temperature')) {
      return "Sentinel AI: Elevated temperature suggests infection. Monitor specifically if > 39°C. Stay hydrated.";
    }
    if (p.contains('hello') || p.contains('hi')) {
      return "Hello. I am Sentinel. I am running in Offline Mode. How can I assist you?";
    }
    
    return "Sentinel AI: I have processed your input: '$prompt'. Please monitor your symptoms. (Simulation Mode - Native Engine requires Xcode fixes)";
  }

  Future<void> unloadModel() async {
    _isLoaded = false;
  }
}
