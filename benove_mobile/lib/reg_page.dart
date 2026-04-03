import 'package:benove_mobile/database/service.dart';
import 'package:benove_mobile/database/user_table/user_table.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RegPage extends StatefulWidget {
  const RegPage({super.key});

  @override
  State<RegPage> createState() => _RegPageState();
}

class _RegPageState extends State<RegPage> {
  TextEditingController emailController = TextEditingController();
  TextEditingController userNameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController passController = TextEditingController();
  TextEditingController repeaetPassController = TextEditingController();
  AuthServices authServices = AuthServices();
  UserTable userTable = UserTable();
  bool _obscurePassword = true;
  bool _obscurePasswordTwo = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center, // // дети по центру по вертикали
          children: [
            Image.asset(
              'images/flutter_ima.png',
              fit: BoxFit
                  .contain, // Изображение полностью помещается внутрь выделенной области
              height: MediaQuery.of(context).size.height * 0.3,
              width: MediaQuery.of(context).size.width * 0.45,
            ),
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.9,
              child: TextField(
                controller: userNameController,
                cursorColor: Colors.black, // мигающий курсор - черного цвета
                style: TextStyle(
                  color: Colors.orange,
                ), // цвет текста при печати
                decoration: InputDecoration(
                  labelStyle: TextStyle(color: Colors.black),
                  labelText:
                      'Имя', // Текст, который становиться плавающим лейблом (плавает вверх, когда начинаешь вводить)
                  hintText:
                      'Как к вам обращаться?', // Серая подсказка внутри поля
                  focusedBorder: OutlineInputBorder(
                    // когда рамка находиться в фокусе (нажали)
                    borderRadius: BorderRadius.circular(
                      15,
                    ), // закругление углов
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                  enabledBorder: OutlineInputBorder(
                    // когда на рамку не нажимали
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
                cursorColor: Colors.black, // мигающий курсор - черного цвета
                style: TextStyle(
                  color: Colors.orange,
                ), // цвет текста при печати
                decoration: InputDecoration(
                  labelStyle: TextStyle(color: Colors.black),
                  labelText:
                      'Почта', // Текст, который становиться плавающим лейблом (плавает вверх, когда начинаешь вводить)
                  hintText: 'user@gmail.com', // Серая подсказка внутри поля
                  focusedBorder: OutlineInputBorder(
                    // когда рамка находиться в фокусе (нажали)
                    borderRadius: BorderRadius.circular(
                      15,
                    ), // закругление углов
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                  enabledBorder: OutlineInputBorder(
                    // когда на рамку не нажимали
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(color: Colors.black26),
                  ),
                ),
              ),
            ),

            SizedBox(
              height: MediaQuery.of(context).size.height * 0.02,
            ), // отступы между полями
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.9,
              child: TextField(
                controller: phoneController,
                cursorColor: Colors.black,
                style: TextStyle(color: Colors.orange),
                decoration: InputDecoration(
                  labelStyle: TextStyle(color: Colors.black),
                  labelText: 'Телефон',
                  hintText: '+7 999 123-45-67',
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
                obscureText: _obscurePassword, // пароль сркыт
                controller: passController,
                cursorColor: Colors.black,
                style: TextStyle(color: Colors.orange),
                decoration: InputDecoration(
                  labelStyle: TextStyle(color: Colors.black),
                  labelText: 'Пароль',
                  hintText: 'Минимум 8 символов',
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePassword
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      }); // скрытие пароля
                    },
                  ),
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
                obscureText: _obscurePasswordTwo,
                controller: repeaetPassController,
                cursorColor: Colors.black,
                style: TextStyle(color: Colors.orange),
                decoration: InputDecoration(
                  labelStyle: TextStyle(color: Colors.black),
                  labelText: 'Повторите пароль',
                  hintText: 'Повторите пароль',
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePasswordTwo
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscurePasswordTwo = !_obscurePasswordTwo;
                      }); // скрытие пароля
                    },
                  ),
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

            Container(
              width: MediaQuery.of(context).size.width * 0.9,
              alignment: Alignment.centerLeft,
              child: InkWell(
                // делает любой виджет кликабельным с эффектом ripple (кружок при нажатии)
                child: Text(
                  'Регистрируясь, вы соглашаетесь с условиями использования и политикой конфиденциальности',
                  style: TextStyle(color: Colors.blue, fontSize: 13),
                ),
                onTap: () {}, // переход на экран восстановления
              ),
            ),
            SizedBox(height: MediaQuery.of(context).size.height * 0.02),
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.055,
              width: MediaQuery.of(context).size.width * 0.9,
              child: ElevatedButton(
                // — это кнопка с подъёмом / тенью (Material 3 стиль)
                style: ButtonStyle(
                  shape: WidgetStatePropertyAll(
                    // значение применяется ко всем состоянием кнопки
                    RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(15),
                    ),
                  ),
                  backgroundColor: WidgetStatePropertyAll(Colors.orange),
                ),
                onPressed: () async {
                  if (emailController.text.isNotEmpty &&
                      userNameController.text.isNotEmpty &&
                      phoneController.text.isNotEmpty &&
                      passController.text.isNotEmpty &&
                      repeaetPassController.text.isNotEmpty) {
                    if (passController.text == repeaetPassController.text) {
                      var user = await authServices.signUp(
                        emailController.text,
                        passController.text,
                      );

                      if (user != null) {
                        await userTable.addUserTable(
                          userNameController.text,
                          emailController.text,
                          passController.text,
                          '',
                        );
                        final prefs = await SharedPreferences.getInstance();
                        await prefs.setBool('isLoggedIn', true);
                        Navigator.popAndPushNamed(context, '/');
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Пользователь не найден!"),
                            backgroundColor: Colors.black,
                          ),
                        );
                      }
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Пароли не совпадает!"),
                          backgroundColor: Colors.black,
                        ),
                      );
                    }
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("Заполните поля!"),
                        backgroundColor: Colors.black,
                      ),
                    );
                  }
                },
                child: Text(
                  'Зарегестрироваться',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            SizedBox(height: MediaQuery.of(context).size.height * 0.02),
            Row(
              mainAxisAlignment:
                  MainAxisAlignment.center, // // дети по центру по вертикали
              children: [
                Text("Уже есть аккаунт?"),
                TextButton(
                  onPressed: () {
                    Navigator.popAndPushNamed(
                      context,
                      '/',
                    ); // переход к странице "Вход"
                  },
                  child: Text("Войти", style: TextStyle(color: Colors.blue)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
