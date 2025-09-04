import 'package:flutter/material.dart';
import 'package:grocery_application/OrderingSys/ordering_screen.dart';

class Cardpayment extends StatefulWidget {
  const Cardpayment({Key? key}) : super(key: key);

  @override
  State<Cardpayment> createState() => _CardpaymentState();
}

class _CardpaymentState extends State<Cardpayment> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Column(
            children: <Widget>[
              AppBar(
                title: const Text('Credit/Debit card'),
              ),
              Padding(
                padding:const EdgeInsets.fromLTRB(20, 10, 20, 20),
                child: Column(
                  children: [
                    Image.asset('images/Cardpic.png'),
                    const SizedBox(height: 20),
                    TextFormField(
                      textAlign: TextAlign.center,
                      decoration: const InputDecoration(
                          floatingLabelAlignment: FloatingLabelAlignment.center,
                          contentPadding: EdgeInsets.all(20),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(
                              Radius.circular(42),
                            ),
                          ),
                          labelText: 'Name On Card',
                      ),
                      maxLength: 30,
                    ),
                    const SizedBox(height: 15),
                    TextFormField(
                      textAlign: TextAlign.center,
                      obscureText: true,
                      decoration: const InputDecoration(
                          floatingLabelAlignment: FloatingLabelAlignment.center,
                          contentPadding: EdgeInsets.all(20),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(
                              Radius.circular(42),
                            ),
                          ),
                          labelText: 'Card Number'),
                      maxLength: 16,
                    ),
                    const SizedBox(height: 15),
                    TextFormField(
                      textAlign: TextAlign.center,
                      decoration: const InputDecoration(
                          floatingLabelAlignment: FloatingLabelAlignment.center,
                          contentPadding: EdgeInsets.all(20),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(
                              Radius.circular(42),
                            ),
                          ),
                          labelText: 'Expiry Date'),
                      maxLength: 4,
                    ),
                    const SizedBox(height: 15),
                    TextFormField(
                      textAlign: TextAlign.center,
                      decoration: const InputDecoration(
                          floatingLabelAlignment: FloatingLabelAlignment.center,
                          contentPadding: EdgeInsets.all(20),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(
                              Radius.circular(42),
                            ),
                          ),
                          labelText: 'CVC Number'),
                      maxLength: 3,
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    ElevatedButton(
                      style: ButtonStyle(
                        backgroundColor: MaterialStateProperty.all(Colors.blue),
                        fixedSize: const MaterialStatePropertyAll(
                          Size(200, 80),
                        ),
                        shape: MaterialStateProperty.all(
                          RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(32),
                          ),
                        ),
                      ),
                      onPressed: () => showDialog<String>(
                        context: context,
                        builder: (BuildContext context) => AlertDialog(
                          content:const Text('ThankYou For Buying This Product'),
                          actions: <Widget>[
                            TextButton(
                              onPressed: () => Navigator.pop(context, 'OK'),
                              child: const Text('OK'),
                            ),],
                        ),
                      ),
                      child: const Text(
                        'Use This Card',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
