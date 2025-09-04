import 'package:flutter/material.dart';
import 'package:grocery_application/OrderingSys/ordering_screen.dart';

class Payondelivery extends StatefulWidget {
  const Payondelivery({Key? key}) : super(key: key);

  @override
  State<Payondelivery> createState() => _PayondeliveryState();
}

class _PayondeliveryState extends State<Payondelivery> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Column(
            children: <Widget>[
              AppBar(
                title: const Text('Pay On Delivery'),
              ),
              Padding(
                padding:const EdgeInsets.fromLTRB(20, 10, 20, 20),
                child: Column(
                  children: [
                    Image.asset('images/deliveryimg.png'),
                    const SizedBox(height: 30),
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
                          labelText: 'State'),
                      maxLength: 30,
                    ),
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
                          labelText: 'Town'),
                      maxLength: 30,
                    ),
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
                          labelText: 'District'),
                      maxLength: 30,
                    ),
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
                          labelText: 'PlotNo/Flatno'),
                      maxLength: 20,
                    ),
                    const SizedBox(
                      height: 20,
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
                        'Order now',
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
