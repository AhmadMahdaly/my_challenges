import 'dart:io';

import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';

Future<String> saveImagePermanently(File imageFile) async {
  final directory = await getApplicationDocumentsDirectory();
  final fileName = '${DateTime.now().millisecondsSinceEpoch}.png';
  final newPath = path.join(directory.path, fileName);
  final newImage = await imageFile.copy(newPath);
  return newImage.path;
}
