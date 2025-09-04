import 'package:flutter/material.dart';
import 'package:grocery_application/screens/home_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _auth = FirebaseAuth.instance;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Image.asset('images/login.jpg'),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Welcome\n Back',
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Lora',
                    ),
                    textAlign: TextAlign.left,
                  ),
                ),
                const SizedBox(
                  height: 28.0,
                ),
                TextFormField(
                  textAlign: TextAlign.center,
                  decoration: InputDecoration(
                    floatingLabelAlignment: FloatingLabelAlignment.center,
                    contentPadding: const EdgeInsets.all(18.0),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(42),
                    ),
                    labelText: 'Email',
                  ),
                ),
                const SizedBox(
                  height: 18.0,
                ),
                TextFormField(
                  obscureText: true,
                  textAlign: TextAlign.center,
                  decoration: InputDecoration(
                    floatingLabelAlignment: FloatingLabelAlignment.center,
                    contentPadding: const EdgeInsets.all(18.0),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(42),
                    ),
                    labelText: 'Password',
                  ),
                ),
                const SizedBox(
                  height: 58.0,
                ),
                ElevatedButton(
                  style: ButtonStyle(
                    backgroundColor:
                        MaterialStateProperty.all(const Color(0xFFF94450)),
                    foregroundColor: MaterialStateProperty.all(Colors.white),
                    // side: MaterialStateProperty.all(),
                    shape: MaterialStateProperty.all(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(32),
                      ),
                    ),
                    fixedSize: MaterialStateProperty.all(const Size(160, 50)),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return const HomeScreen();
                        },
                      ),
                    );
                  },
                  child: const Text(
                    'Login',
                    style: TextStyle(
                      fontSize: 20,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
