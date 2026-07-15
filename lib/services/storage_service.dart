import 'package:path_provider/path_provider.dart';

class StorageService {
  Future<String> getAppPath() async {
    final dir = await getApplicationDocumentsDirectory();
    return dir.path;
  }
}