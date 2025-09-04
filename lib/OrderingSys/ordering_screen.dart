import 'package:flutter/material.dart';
import 'package:grocery_application/OrderingSys/cardpayment.dart';
import 'package:grocery_application/OrderingSys/payondelivery.dart';

class OrderingScreen extends StatefulWidget {
  const OrderingScreen({Key? key}) : super(key: key);

  @override
  State<OrderingScreen> createState() => _OrderingScreenState();
}

class _OrderingScreenState extends State<OrderingScreen> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const FittedBox(
            alignment: Alignment.topCenter,
            child: Text(
              'How Do You Want To Buy This Product',
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
          ),
          const SizedBox(height: 30),
          FittedBox(
            alignment: Alignment.center,
            child: ElevatedButton(
              style:  ButtonStyle(
                backgroundColor:const MaterialStatePropertyAll(Colors.cyanAccent),
                iconSize:const MaterialStatePropertyAll(50),
                shape: MaterialStateProperty.all(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(32),
                  ),
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return const Payondelivery();
                    },
                  ),
                );
              },
              child: const Text('Cash on delivery'),
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          FittedBox(
            alignment: Alignment.center,
            child: ElevatedButton(
              style: ButtonStyle(
                backgroundColor:const MaterialStatePropertyAll(Colors.cyanAccent),
                shape: MaterialStateProperty.all(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(32),
                  ),
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return const Cardpayment();
                    },
                  ),
                );
              },
              child: const Text('Credit/Debit Cards'),
            ),
          )
        ],
      ),
    );
  }
}

List<Favorite> likedproduct = [];

class Favorite {}
