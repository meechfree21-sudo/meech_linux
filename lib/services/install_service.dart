import 'download_service.dart';

class InstallService {
  final DownloadService _download = DownloadService();

  Future<void> installUbuntu({
    required Function(double progress) onProgress,
  }) async {
    // सध्या test download
    await _download.downloadFile(
      url: "https://speed.hetzner.de/100MB.bin",
      fileName: "test.bin",
      onProgress: onProgress,
    );
  }
}