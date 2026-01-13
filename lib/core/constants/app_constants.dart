class AppConstants {
  static const String modelFileName = 'Llama-3.2-1B-Instruct-Q4_K_M.gguf';
  
  // Real URL - Llama 3.2 1B (700MB)
  static const String modelDownloadUrl = 
      'https://huggingface.co/bartowski/Llama-3.2-1B-Instruct-GGUF/resolve/main/Llama-3.2-1B-Instruct-Q4_K_M.gguf';
  
  // 100MB min valid size
  static const int expectedModelSize = 700 * 1024 * 1024;
  static const int minValidFileSize = 100 * 1024 * 1024;
}
