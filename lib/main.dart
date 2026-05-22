import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/firebase_options.dart';
import 'package:flutter_application_1/screens/home.page.dart';
import 'package:flutter_application_1/screens/login.page.dart';
import 'package:flutter_application_1/screens/map.page.dart';
import 'package:flutter_application_1/screens/register.page.dart';

final FirebaseAuth _auth = FirebaseAuth.instance;
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "multi task application",
      initialRoute: '/register',
      routes: {
        '/home':(context) => HomePage(),
        '/login':(context) => LoginPage(),
        '/register':(context) => RegisterPage(),
        '/map':(context) => MapPage(),

      },);
  }
}

