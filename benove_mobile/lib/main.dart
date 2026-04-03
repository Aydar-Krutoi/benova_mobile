import 'package:benove_mobile/auth_page.dart';
import 'package:benove_mobile/bottom/bottom_profile.dart';
import 'package:benove_mobile/bottom/bottom_home.dart';
import 'package:benove_mobile/bottom/bottom_listing.dart';
import 'package:benove_mobile/bottom/profile/notifications.dart';
import 'package:benove_mobile/check.dart';
import 'package:benove_mobile/home.dart';
import 'package:benove_mobile/recoveryPass.dart';
import 'package:benove_mobile/reg_page.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://sfnrloqbmhnvtzxoumbn.supabase.co',
    anonKey: 'sb_publishable_m-kF8YT6AMhw353I6x-yUg_lEsdGzIB',
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Benova',
      theme: ThemeData.light(),
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/':(context) => CheckPage(),
        '/auth': (context) => AuthPage(), 
        '/reg': (context) => RegPage(), 
        '/home': (context) => HomePage(),
        '/recoveryPass': (context) => RecoveryPass(),
        '/mainHome' : (context) => BottomHomePage(),
        '/mainProfile' : (context) => BottomProfilePage(),
        '/mainSearch' : (context) => BottomHomePage(),
        '/mainSell' : (context) => BottomSellPage(),
        '/notifications' : (context) => NotificationsPage(),
      },
    );
  }
}

