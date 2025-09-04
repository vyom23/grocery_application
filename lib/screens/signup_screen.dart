import 'package:flutter/material.dart';
import 'package:grocery_application/screens/home_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({Key? key}) : super(key: key);

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _auth = FirebaseAuth.instance;
  final signUpKey = GlobalKey<FormState>();

  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Form(
            key: signUpKey,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Image.asset('images/login.jpg'),
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'SignUp',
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
                    controller: nameController,
                    textAlign: TextAlign.center,
                    decoration: InputDecoration(
                      floatingLabelAlignment: FloatingLabelAlignment.center,
                      contentPadding: const EdgeInsets.all(18.0),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(42),
                      ),
                      labelText: 'Name',
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Name cannot be empty.';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(
                    height: 18.0,
                  ),
                  TextFormField(
                    keyboardType: TextInputType.emailAddress,
                    controller: emailController,
                    textAlign: TextAlign.center,
                    decoration: InputDecoration(
                      floatingLabelAlignment: FloatingLabelAlignment.center,
                      contentPadding: const EdgeInsets.all(18.0),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(42),
                      ),
                      labelText: 'Enter Your Email',
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Email cannot be empty.';
                      } else if (!RegExp(
                              r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                          .hasMatch(value)) {
                        return 'Email is not valid.';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(
                    height: 18.0,
                  ),
                  TextFormField(
                    obscureText: true,
                    controller: passController,
                    decoration: InputDecoration(
                      floatingLabelAlignment: FloatingLabelAlignment.center,
                      contentPadding: const EdgeInsets.all(18.0),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(42),
                      ),
                      labelText: 'Enter Your Password',
                    ),
                    textAlign: TextAlign.center,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Password cannot be empty.';
                      } else if (value.length < 6 || value.length > 12) {
                        return 'Password cannot be less than 6 or greater than 12';
                      }
                      return null;
                    },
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
                      shape: MaterialStateProperty.all(RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(32))),
                      fixedSize: MaterialStateProperty.all(const Size(160, 50)),
                    ),
                    onPressed: () async {
                      try {
                        final newUser =
                            await _auth.createUserWithEmailAndPassword(
                          email: emailController.text.trim(),
                          password: passController.text.trim(),
                        );
                        if (newUser != null){
                          Navigator.pushNamed(context, HomeScreen.id);
                        }
                      }
                      catch (e) {
                        print(e);
                      }
                      if (signUpKey.currentState!.validate()) {
                        var push = Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) {
                              return const HomeScreen();
                            },
                          ),
                        );
                      }
                    },
                    child: const Text(
                      'Signup',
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
      ),
    );
  }
}
