import 'dart:io';
import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:mobile_app/core/constants/app_constants.dart';

class ModelService {
  final Dio _dio = Dio();

  Future<String> get _modelDirectory async {
    final directory = await getApplicationSupportDirectory();
    final modelDir = Directory('${directory.path}/models');
    if (!await modelDir.exists()) {
      await modelDir.create(recursive: true);
    }
    return modelDir.path;
  }

  Future<File> get _modelFile async {
    final dir = await _modelDirectory;
    return File('$dir/${AppConstants.modelFileName}');
  }

  Future<bool> isModelDownloaded() async {
    final file = await _modelFile;
    if (!await file.exists()) {
      print("[ModelService] Model file does not exist.");
      return false;
    }
    
    final fileSize = await file.length();
    print("[ModelService] Model file exists, size: $fileSize bytes");
    if (fileSize < AppConstants.minValidFileSize) {
      print("[ModelService] File too small (expected ~${AppConstants.expectedModelSize} bytes). Deleting.");
      await file.delete();
      return false;
    }
    
    return true;
  }

  Future<void> downloadModel({
    required Function(double progress) onProgress,
    required Function() onComplete,
    required Function(String error) onError,
  }) async {
    try {
      final file = await _modelFile;
      print("[ModelService] Starting download from: ${AppConstants.modelDownloadUrl}");
      print("[ModelService] Saving to: ${file.path}");
      
      final response = await _dio.download(
        AppConstants.modelDownloadUrl,
        file.path,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            onProgress(received / total);
          }
        },
      );
      
      print("[ModelService] Download response status: ${response.statusCode}");
      
      final savedFile = await _modelFile;
      if (await savedFile.exists()) {
        final size = await savedFile.length();
        print("[ModelService] File saved successfully, size: $size bytes");
      } else {
        print("[ModelService] ERROR: File was not saved!");
        onError("File was not saved after download.");
        return;
      }
      
      onComplete();
    } on DioException catch (e) {
      print("[ModelService] DioException: ${e.type} - ${e.message}");
      print("[ModelService] Response: ${e.response?.statusCode} - ${e.response?.statusMessage}");
      onError("Download failed: ${e.response?.statusCode ?? e.message}");
    } catch (e) {
      print("[ModelService] General Error: $e");
      onError(e.toString());
    }
  }

  Future<void> deleteModel() async {
    final file = await _modelFile;
    if (await file.exists()) {
      await file.delete();
    }
  }
}
