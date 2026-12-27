import 'dart:io';

import 'package:path_provider/path_provider.dart';

Future<String?> saveGradientFile(String fileName, String content) async {
  final directory = await getApplicationDocumentsDirectory();
  final file = File('${directory.path}${Platform.pathSeparator}$fileName');
  await file.writeAsString(content);
  return file.path;
}
