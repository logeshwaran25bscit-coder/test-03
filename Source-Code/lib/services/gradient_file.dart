import 'gradient_file_io.dart'
    if (dart.library.html) 'gradient_file_unavailable.dart' as platform;

Future<String?> saveGradientFile(String fileName, String content) =>
    platform.saveGradientFile(fileName, content);
