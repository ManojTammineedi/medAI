import 'package:flutter/material.dart';
import 'package:mobile_app/features/dashboard/dashboard_screen.dart';
import 'package:mobile_app/features/setup/setup_screen.dart';
import 'package:mobile_app/services/model_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  final modelService = ModelService();
  print("[main] Checking if model is downloaded...");
  final isModelReady = await modelService.isModelDownloaded();
  print("[main] Model ready: $isModelReady");

  runApp(MyApp(isModelReady: isModelReady));
}

class MyApp extends StatelessWidget {
  final bool isModelReady;
  
  const MyApp({super.key, required this.isModelReady});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MedAI Sentinel',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: isModelReady ? const DashboardScreen() : const SetupScreen(),
    );
  }
}
