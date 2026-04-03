import 'package:benove_mobile/bottom/profile/edit_profile.dart';
import 'package:benove_mobile/database/service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class BottomProfilePage extends StatefulWidget {
  const BottomProfilePage({super.key});

  @override
  State<BottomProfilePage> createState() => _BottomProfilePageState();
}

class _BottomProfilePageState extends State<BottomProfilePage> {
  final user_id = Supabase
      .instance
      .client
      .auth
      .currentUser!
      .id; // ид вошедшего пользователя
  dynamic docs; // данные пользователя

  Future<void> getUserById() async {
    try {
      var user = await Supabase.instance.client
          .from('users')
          .select()
          .eq('id', user_id)
          .single();

      setState(() {
        // данные поменялись бы , но не переририсовалась б
        docs =
            user; // сохраняем пользователя которого ранее искали по ид когда он авторизовавлся
      });
    } catch (e) {
      return;
    }
  }

  @override
  void initState() {
    // при открытии страницы сразу подгружает данные
    getUserById();
    super.initState();
  }

  AuthServices authServices = AuthServices();
  @override
  Widget build(BuildContext context) {
    if (docs == null) {
      return const Scaffold(
        backgroundColor: Colors.white,
        body: Center(child: CircularProgressIndicator(
          color: Colors.orange,
        )),
      );
    }

    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.2,
              width: MediaQuery.of(context).size.width * 0.37,
              child: CircleAvatar(
                backgroundImage: NetworkImage(docs['avatar']),
                radius: 60,
                backgroundColor: Colors.grey[300],
                //  child: Icon(Icons.person, size: 80, color: Colors.grey),
              ),
            ),

            Container(
              alignment: Alignment.center,
              child: Text(docs['full_name'], style: TextStyle(fontSize: 18)),
            ),
            Container(
              padding: EdgeInsets.all(5),
              alignment: Alignment.center,
              child: Text(docs['email'], style: TextStyle(color: Colors.grey)),
            ),

            InkWell(
              child: Text(
                'Редактировать профиль',
                style: TextStyle(color: Colors.blue),
              ),
              onTap: () {
                Navigator.push(
                  context,
                  CupertinoPageRoute(
                    builder: (context) => EditProfilePage(docs: docs),
                  ), // переход справа налево с передачой данных
                );
              },
            ),

            // SizedBox(height: MediaQuery.of(context).size.height * 0.02),

            // SizedBox(
            //   width: MediaQuery.of(context).size.width * 0.9,
            //   child: Card(
            //     color: Colors.white,
            //     child: Column(
            //       children: [
            //         ListTile(
            //           leading: Icon(Icons.inventory),
            //           trailing: Icon(Icons.chevron_right),
            //           title: Text('Мои объявления'),
            //         ),
            //       ],
            //     ),
            //   ),
            // ),

            SizedBox(height: MediaQuery.of(context).size.height * 0.04),
            // Container(
            //   padding: EdgeInsets.fromLTRB(25, 10, 10, 10),
            //   alignment: Alignment.topLeft,
            //   child: Text('Настройки', style: TextStyle(fontSize: 16)),
            // ),

            SizedBox(
              width: MediaQuery.of(context).size.width * 0.9,
              child: Card(
                color: Colors.white,
                child: Column(
                  children: [
                    ListTile(
                      leading: Icon(Icons.lock),
                      trailing: Icon(Icons.chevron_right),
                      title: Text('Безопастность'),
                    ),
                    ListTile(
                      leading: Icon(Icons.notifications),
                      trailing: Icon(Icons.chevron_right),
                      title: Text('Уведомления'),
                      onTap: () => Navigator.popAndPushNamed(context, '/notifications'),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: MediaQuery.of(context).size.height * 0.02),

            SizedBox(
              height: MediaQuery.of(context).size.height * 0.055,
              width: MediaQuery.of(context).size.width * 0.8,
              child: ElevatedButton(
                style: ButtonStyle(
                  shape: WidgetStatePropertyAll(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(15),
                    ),
                  ),
                  backgroundColor: WidgetStatePropertyAll(Colors.orange),
                ),
                onPressed: () {},
                child: Text(
                  'Разместить объявление',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),

            SizedBox(height: MediaQuery.of(context).size.height * 0.02),

            SizedBox(
              height: MediaQuery.of(context).size.height * 0.055,
              width: MediaQuery.of(context).size.width * 0.8,
              child: ElevatedButton(
                style: ButtonStyle(
                  shape: WidgetStatePropertyAll(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(15),
                    ),
                  ),
                  backgroundColor: WidgetStatePropertyAll(Colors.red),
                ),
                onPressed: () async {
                  await authServices.logOut();
                  final prefs = await SharedPreferences.getInstance();
                  await prefs.setBool('isLoggedIn', false);
                  Navigator.popAndPushNamed(context, '/auth');
                },
                child: Text(
                  "Выйти",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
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
