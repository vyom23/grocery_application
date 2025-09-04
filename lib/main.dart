import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:grocery_application/screens/splash_screen.dart';
// import 'package:grocery_application/screens/signup_screen.dart';
// import 'package:grocery_application/screens/login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const Root());
}

class Root extends StatelessWidget {
  const Root({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
          fontFamily: 'Lora'
      ),
      initialRoute: SplashScreen.id,
      routes:  {
        SplashScreen.id :(context)=> const SplashScreen(),
      },
      home: const SplashScreen(),
    );
  }
}

