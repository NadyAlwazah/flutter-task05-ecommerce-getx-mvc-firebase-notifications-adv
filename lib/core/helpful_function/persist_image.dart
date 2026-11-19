import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

Future<File> persistImage(File image, {String prefix = 'image'}) async {
  final dir = await getApplicationDocumentsDirectory();

  final ext = p.extension(image.path);

  final fileName = '${prefix}_${DateTime.now().millisecondsSinceEpoch}$ext';

  return image.copy('${dir.path}/$fileName');
}
