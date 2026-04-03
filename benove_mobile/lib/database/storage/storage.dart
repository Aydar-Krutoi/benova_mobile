import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:path/path.dart' as path;

class StorageCloud {
  final Supabase supabase = Supabase.instance;
// метод принимает изображение 
  Future<void> addImageCloud(XFile imageFile) async {
    try {      // берем только имя файла а не путь
      final fileName = path.basename(imageFile.path);
      await supabase.client.storage
          .from('Storage') // выбираем bucket для загрузки
          .upload(fileName, File(imageFile.path))// загружаем локальный файл в Storage
          .then((value) => print("Completed")); // после успешной загрузки выводим сообщение
    } catch (e) {
      return;
    }
  }
}
