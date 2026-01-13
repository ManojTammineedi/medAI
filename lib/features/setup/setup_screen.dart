import 'package:flutter/material.dart';
import 'package:mobile_app/services/model_service.dart';
import 'package:mobile_app/features/dashboard/dashboard_screen.dart';

class SetupScreen extends StatefulWidget {
  const SetupScreen({super.key});

  @override
  State<SetupScreen> createState() => _SetupScreenState();
}

class _SetupScreenState extends State<SetupScreen> {
  final ModelService _modelService = ModelService();
  double _progress = 0.0;
  bool _isDownloading = false;
  String? _errorMessage;

  Future<void> _startDownload() async {
    print("Starting download process...");
    setState(() {
      _isDownloading = true;
      _errorMessage = null;
    });

    await _modelService.downloadModel(
      onProgress: (progress) {
        print("Download progress: $progress");
        setState(() {
          _progress = progress;
        });
      },
      onComplete: () {
        print("Download complete!");
        if (mounted) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (_) => const DashboardScreen()),
          );
        }
      },
      onError: (error) {
        print("Download error: $error");
        if (mounted) {
          setState(() {
            _isDownloading = false;
            _errorMessage = error;
          });
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(Icons.security, size: 80, color: Colors.blue),
            const SizedBox(height: 24),
            const Text(
              'Sentinel Intelligence Setup',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            const Text(
              'To ensure your medical data stays private, we need to download the AI brain to your device. This happens only once.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 48),
            if (_isDownloading) ...[
              LinearProgressIndicator(value: _progress),
              const SizedBox(height: 8),
              Text(
                'Downloading Intelligence... ${(_progress * 100).toStringAsFixed(1)}%',
                textAlign: TextAlign.center,
              ),
            ] else ...[
              ElevatedButton(
                onPressed: _startDownload,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text('Download Intelligence (750 MB)'),
              ),
            ],
            if (_errorMessage != null) ...[
              const SizedBox(height: 16),
              Text(
                _errorMessage!,
                style: const TextStyle(color: Colors.red),
                textAlign: TextAlign.center,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
