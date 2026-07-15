import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

class DownloadService {
  Future<String> downloadFile({
    required String url,
    required String fileName,
    Function(double)? onProgress,
  }) async {
    final dir = await getApplicationDocumentsDirectory();

    final file = File("${dir.path}/$fileName");

    final request = await http.Client().send(http.Request("GET", Uri.parse(url)));

    final total = request.contentLength ?? 0;

    int received = 0;

    final sink = file.openWrite();

    await for (final chunk in request.stream) {
      received += chunk.length;
      sink.add(chunk);

      if (total > 0 && onProgress != null) {
        onProgress(received / total);
      }
    }

    await sink.close();

    return file.path;
  }
}