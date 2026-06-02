import 'dart:io';

import 'package:benove_mobile/database/storage/storage.dart';
import 'package:benove_mobile/database/user_table/user_table.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as path;
import 'package:supabase_flutter/supabase_flutter.dart';

//widget — это текущий экземпляр виджета EditProfilePage,
// через который состояние получает все параметры, переданные в конструктор.
// Поэтому всё входное - в StatefulWidget, а изменяемое - в State.
// ignore: must_be_immutable
class EditProfilePage extends StatefulWidget { // входные данные экрана
  dynamic docs;
  EditProfilePage({super.key, this.docs});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  TextEditingController userNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();

  String? url; // ссылка на картинку

  File? _selectFile;
  XFile? _file; // выбранная картинка от image_picker
  StorageCloud storageCloud = StorageCloud();

  UserTable userTable = UserTable();
  String user_id = Supabase.instance.client.auth.currentUser!.id;

  Future<void> selectIamgeGallery() async {
    // Пользователь нажимает кнопку "Выбрать из галереи" - вызывается эта функция.
    final returnImage = await ImagePicker().pickImage(
      source: ImageSource.gallery, // открыть галерию
    );

    setState(() {
      _selectFile = File(_selectFile!.path);
      _file = returnImage; // сохраняем сюда
    });
  }

  Future<void> uploadImage() async {
    // загружаем картину
    try {
      await storageCloud.addImageCloud(_file!);
    } catch (e) {
      return;
    }
  }

  Future<void> downloadUrl() async {
    // публичная ссылка к картине
    try {
      final fileName = await path.basename(_file!.path);
      final image = Supabase.instance.client.storage
          .from('Storage')
          .getPublicUrl(fileName);

      setState(() {
        url = image;
      });
    } catch (e) {
      return;
    }
  }

  Future<void> pushImageSupabase() async {
    try {
      showDialog( // дает фону индикатора чуть темноты , чтобы было понятно по визуалу идет загрузка
        context: context,
        builder: (context) =>
            Center(child: CircularProgressIndicator(color: Colors.orange)),
      );
      await uploadImage();
      await Future.delayed(Duration(seconds: 4));
      await downloadUrl();

      await userTable.updateImage(url!, user_id);

      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Успешное сохранение!"),
          backgroundColor: Color.fromARGB(156, 27, 12, 34),
        ),
      );
    } catch (e) {
      return;
    }
  }

  @override
  void initState() {
    // чтоб при входе подтягивались наши поля
    userNameController.text = widget.docs['full_name'];
    emailController.text = widget.docs['email'];
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // !!! widget это ссылка на наш EditProfilePage
    if (widget.docs == null) {
      return const Scaffold(
        backgroundColor: Colors.white,
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text('Профиль', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Center(
        child: Column(
          children: [
            SizedBox(height: MediaQuery.of(context).size.height * 0.05),

            SizedBox(
              height: MediaQuery.of(context).size.height * 0.2,
              width: MediaQuery.of(context).size.width * 0.37,
              child: CircleAvatar(
                backgroundImage: NetworkImage(widget.docs['avatar']),
                radius: 60,
                backgroundColor: Colors.grey[300],
                //  child: Icon(Icons.person, size: 80, color: Colors.grey),
              ),
            ),

            SizedBox(height: MediaQuery.of(context).size.height * 0.02),

            TextButton.icon(
              onPressed: () async {
                await selectIamgeGallery();
              },
              icon: Icon(
                Icons.add_photo_alternate,
                color: Colors.orange,
                size: 20,
              ),
              label: Text(
                'Добавить фото',
                style: TextStyle(color: Colors.orange, fontSize: 16),
              ),
            ),

            SizedBox(height: MediaQuery.of(context).size.height * 0.04),

            SizedBox(
              width: MediaQuery.of(context).size.width * 0.9,
              child: TextField(
                controller: userNameController,
                cursorColor: Colors.black,
                style: TextStyle(color: Colors.black),
                decoration: InputDecoration(
                  labelStyle: TextStyle(color: Colors.black),
                  labelText: 'Имя',
                  hintText: 'Введите новое имя',
                  prefixIcon: Icon(Icons.person),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(color: Colors.black26),
                  ),
                ),
              ),
            ),

            SizedBox(height: MediaQuery.of(context).size.height * 0.02),
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.9,
              child: TextField(
                controller: emailController,
                enabled: false, // человек не может вводить
                cursorColor: Colors.black,
                style: TextStyle(color: Colors.black),
                decoration: InputDecoration(
                  labelStyle: TextStyle(color: Colors.black),
                  labelText: 'Email',
                  hintText: 'Введите новое имя',
                  prefixIcon: Icon(Icons.email),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                  disabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(color: Colors.black26),
                  ),
                ),
              ),
            ),

            SizedBox(height: MediaQuery.of(context).size.height * 0.03),

            SizedBox(
              height: MediaQuery.of(context).size.height * 0.055,
              width: MediaQuery.of(context).size.width * 0.8,
              child: OutlinedButton(
                style: ButtonStyle(
                  shape: WidgetStatePropertyAll(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  backgroundColor: WidgetStatePropertyAll(Colors.white),
                ),
                onPressed: () {
                  Navigator.popAndPushNamed(context, '/recoveryPass');
                },
                child: const Text(
                  'Изменить пароль',
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            SizedBox(height: MediaQuery.of(context).size.height * 0.02),

            SizedBox(
              height: MediaQuery.of(context).size.height * 0.055,
              width: MediaQuery.of(context).size.width * 0.8,
              child: OutlinedButton(
                style: ButtonStyle(
                  shape: WidgetStatePropertyAll(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  backgroundColor: WidgetStatePropertyAll(Colors.orange),
                ),
                onPressed: () async {
                  if (_selectFile != null &&
                      userNameController.text.isNotEmpty) {
                    // логика сохранение Картинки и Имя
                    await pushImageSupabase();
                    await userTable.updateName(
                      userNameController.text,
                      user_id,
                    );
                    Navigator.pop(context);
                  } else {
                    if (_selectFile != null &&
                        userNameController.text == widget.docs['full_name']) {
                      // Только картинки
                      await pushImageSupabase();
                      Navigator.pop(context);

                    } else {
                      if (_selectFile == null &&
                          userNameController.text != widget.docs['full_name']) {
                        // Только Имя
                        await userTable.updateName(
                          userNameController.text,
                          user_id,
                        );
                        Navigator.pop(context);
                      }
                    }
                  }
                },
                child: const Text(
                  'Сохранить',
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
