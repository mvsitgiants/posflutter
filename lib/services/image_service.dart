import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;
import 'package:flutter/services.dart';
import 'dart:typed_data';

class ImageService {
  static Future<String> getImagesDirectory() async {
    if (kIsWeb) {
      throw UnsupportedError('getImagesDirectory() not supported on web');
    }
    final appDir = await getApplicationDocumentsDirectory();
    final imagesDir = Directory(path.join(appDir.path, 'images'));
    if (!await imagesDir.exists()) {
      await imagesDir.create(recursive: true);
    }
    return imagesDir.path;
  }

  static Future<String> saveImage(File imageFile, String itemId) async {
    if (kIsWeb) {
      // On web, we can't save to file system, return asset path
      return 'items/$itemId.png';
    }
    final imagesDir = await getImagesDirectory();
    final extension = path.extension(imageFile.path);
    final fileName =
        '${itemId}_${DateTime.now().millisecondsSinceEpoch}$extension';
    final destination = File(path.join(imagesDir, fileName));
    await imageFile.copy(destination.path);
    return 'images/$fileName';
  }

  static Future<String?> getImagePath(String imagePath) async {
    if (imagePath.startsWith('items/') || imagePath.startsWith('assets/')) {
      // Asset image, return as is for Image.asset
      return imagePath;
    }

    if (kIsWeb) {
      // On web, local file images are not supported
      return null;
    }

    if (imagePath.startsWith('images/')) {
      final appDir = await getApplicationDocumentsDirectory();
      final fullPath = path.join(appDir.path, imagePath);
      final file = File(fullPath);
      if (await file.exists()) {
        return fullPath;
      }
    }

    return null;
  }

  static Future<bool> deleteImage(String imagePath) async {
    if (kIsWeb) {
      // On web, we can't delete local files
      return false;
    }
    try {
      if (imagePath.startsWith('images/')) {
        final appDir = await getApplicationDocumentsDirectory();
        final fullPath = path.join(appDir.path, imagePath);
        final file = File(fullPath);
        if (await file.exists()) {
          await file.delete();
          return true;
        }
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  static Future<String?> copyAssetImageToLocal(
      String assetPath, String itemId) async {
    try {
      final ByteData data = await rootBundle.load(assetPath);
      final Uint8List bytes = data.buffer.asUint8List();
      final imagesDir = await getImagesDirectory();
      final extension = path.extension(assetPath);
      final fileName =
          '${itemId}_${DateTime.now().millisecondsSinceEpoch}$extension';
      final destination = File(path.join(imagesDir, fileName));
      await destination.writeAsBytes(bytes);
      return 'images/$fileName';
    } catch (e) {
      return null;
    }
  }

  static Future<File?> getImageFile(String imagePath) async {
    final fullPath = await getImagePath(imagePath);
    if (fullPath != null && !fullPath.startsWith('items/')) {
      return File(fullPath);
    }
    return null;
  }
}
