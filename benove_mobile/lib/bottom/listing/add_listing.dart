import 'dart:io';

import 'package:benove_mobile/database/product_table/product_table.dart';
import 'package:benove_mobile/database/storage/storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as path;
import 'package:supabase_flutter/supabase_flutter.dart';

class AddListingPage extends StatefulWidget {
  const AddListingPage({super.key});

  @override
  State<AddListingPage> createState() => _AddListingPageState();
}

class _AddListingPageState extends State<AddListingPage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController countController = TextEditingController();
  final StorageCloud storageCloud = StorageCloud();
  final ProductTable productTable = ProductTable();
  final SupabaseClient supabase = Supabase.instance.client;
  final String userId = Supabase.instance.client.auth.currentUser!.id;
  String? selectedCategoryName;
  int? selectedCategoryId;
  String? imageUrl;
  File? selectFile;
  XFile? file;

  Future<void> selectImageGallery() async {
    final returnImage = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );

    if (returnImage == null) return;

    setState(() {
      file = returnImage;
      selectFile = File(returnImage.path);
    });
  }

  Future<void> uploadImage() async {
    try {
      await storageCloud.addImageCloud(file!);
    } catch (e) {
      return;
    }
  }

  Future<void> downloadUrl() async {
    try {
      final fileName = path.basename(file!.path);
      final image = supabase.storage.from('Storage').getPublicUrl(fileName);

      setState(() {
        imageUrl = image;
      });
    } catch (e) {
      return;
    }
  }

  Future<void> openCategoryPicker() async {
    try {
      final categories = await supabase
          .from('product_categories')
          .select('id, name');

      if (!mounted) return;

      await showModalBottomSheet(
        context: context,
        backgroundColor: Colors.white,
        builder: (context) {
          return SafeArea(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                return ListTile(
                  title: Text(
                    category['name'],
                    style: const TextStyle(color: Colors.black),
                  ),
                  onTap: () {
                    setState(() {
                      selectedCategoryId = category['id'];
                      selectedCategoryName = category['name'];
                    });
                    Navigator.pop(context);
                  },
                );
              },
            ),
          );
        },
      );
    } catch (e) {
      return;
    }
  }

  Future<void> pushListingSupabase() async {
    try {
      showDialog(
        context: context,
        builder: (context) =>
            const Center(child: CircularProgressIndicator(color: Colors.orange)),
      );

      await uploadImage();
      await Future.delayed(const Duration(seconds: 2));
      await downloadUrl();

      await productTable.addProductTable(
        selectedCategoryId!,
        userId,
        nameController.text,
        imageUrl!,
        descriptionController.text,
        num.parse(priceController.text),
        int.parse(countController.text),
        true,
      );

      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Объявление опубликовано!"),
          backgroundColor: Color.fromARGB(156, 27, 12, 34),
        ),
      );
      Navigator.pop(context);
    } catch (e) {
      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          'Создать объявление',
          style: TextStyle(color: Colors.black),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.9,
                child: Container(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    onPressed: () async {
                      await selectImageGallery();
                    },
                    icon: const Icon(
                      Icons.add_photo_alternate,
                      color: Colors.orange,
                      size: 20,
                    ),
                    label: const Text(
                      'Добавить фото',
                      style: TextStyle(color: Colors.orange, fontSize: 16),
                    ),
                  ),
                ),
              ),
              SizedBox(height: MediaQuery.of(context).size.height * 0.03),
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.9,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 18,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    side: const BorderSide(color: Colors.black26),
                    backgroundColor: Colors.white,
                  ),
                  onPressed: () async {
                    await openCategoryPicker();
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        selectedCategoryName ?? 'Выберите категорию',
                        style: TextStyle(
                          color: selectedCategoryName == null
                              ? Colors.black54
                              : Colors.black,
                          fontSize: 16,
                        ),
                      ),
                      const Icon(Icons.keyboard_arrow_down, color: Colors.black54),
                    ],
                  ),
                ),
              ),
              SizedBox(height: MediaQuery.of(context).size.height * 0.02),
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.9,
                child: TextField(
                  controller: nameController,
                  cursorColor: Colors.black,
                  style: const TextStyle(color: Colors.black),
                  decoration: InputDecoration(
                    labelStyle: const TextStyle(color: Colors.black),
                    labelText: 'Название',
                    hintText: 'Например: iPhone 13, 128 ГБ',
                    prefixIcon: const Icon(Icons.shopping_bag),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: const BorderSide(color: Colors.blue),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: const BorderSide(color: Colors.black26),
                    ),
                  ),
                ),
              ),
              SizedBox(height: MediaQuery.of(context).size.height * 0.02),
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.9,
                child: TextField(
                  controller: descriptionController,
                  cursorColor: Colors.black,
                  maxLines: 4,
                  style: const TextStyle(color: Colors.black),
                  decoration: InputDecoration(
                    labelStyle: const TextStyle(color: Colors.black),
                    labelText: 'Описание',
                    hintText: 'Опишите товар',
                    prefixIcon: const Icon(Icons.description),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: const BorderSide(color: Colors.blue),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: const BorderSide(color: Colors.black26),
                    ),
                  ),
                ),
              ),
              SizedBox(height: MediaQuery.of(context).size.height * 0.02),
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.9,
                child: TextField(
                  controller: priceController,
                  cursorColor: Colors.black,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  style: const TextStyle(color: Colors.black),
                  decoration: InputDecoration(
                    labelStyle: const TextStyle(color: Colors.black),
                    labelText: 'Цена',
                    hintText: 'Введите цену',
                    prefixIcon: const Icon(Icons.payments),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: const BorderSide(color: Colors.blue),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: const BorderSide(color: Colors.black26),
                    ),
                  ),
                ),
              ),
              SizedBox(height: MediaQuery.of(context).size.height * 0.02),
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.9,
                child: TextField(
                  controller: countController,
                  cursorColor: Colors.black,
                  keyboardType: TextInputType.number,
                  style: const TextStyle(color: Colors.black),
                  decoration: InputDecoration(
                    labelStyle: const TextStyle(color: Colors.black),
                    labelText: 'Количество',
                    hintText: 'Введите количество товара',
                    prefixIcon: const Icon(Icons.numbers),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: const BorderSide(color: Colors.blue),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: const BorderSide(color: Colors.black26),
                    ),
                  ),
                ),
              ),
              SizedBox(height: MediaQuery.of(context).size.height * 0.03),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.055,
                width: MediaQuery.of(context).size.width * 0.8,
                child: ElevatedButton(
                  style: ButtonStyle(
                    shape: WidgetStatePropertyAll(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    backgroundColor: const WidgetStatePropertyAll(Colors.orange),
                  ),
                  onPressed: () async {
                    if (selectFile == null ||
                        selectedCategoryId == null ||
                        nameController.text.isEmpty ||
                        descriptionController.text.isEmpty ||
                        priceController.text.isEmpty ||
                        countController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Заполните поля!"),
                          backgroundColor: Colors.black,
                        ),
                      );
                    } else {
                      await pushListingSupabase();
                    }
                  },
                  child: const Text(
                    'Опубликовать',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              SizedBox(height: MediaQuery.of(context).size.height * 0.02),
            ],
          ),
        ),
      ),
    );
  }
}