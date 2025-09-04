import 'package:flutter/material.dart';
import 'package:grocery_application/OrderingSys/ordering_screen.dart';

class Productscreen extends StatefulWidget {
  const Productscreen(
      {Key? key,
      required this.productName,
      required this.productDes,
      required this.img,
      required this.productPrice})
      : super(key: key);
  final String productName;
  final String productDes;
  final String img;
  final String productPrice;

  @override
  State<Productscreen> createState() => _ProductscreenState();
}

class _ProductscreenState extends State<Productscreen> {
  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black,
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          children: [
            Row(
              children: <Widget>[
                Align(
                  alignment: Alignment.topLeft,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      width: 80,
                      height: 80,
                      color: const Color(0xFF656262),
                      child: IconButton(
                        onPressed: () => Navigator.pop(
                          context,
                        ),
                        icon: const Icon(
                          Icons.arrow_back_ios_new_rounded,
                          color: Colors.white,
                          size: 55,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Image(
              height: 300,
              image: AssetImage(
                widget.img,
              ),
            ),
            Align(
              alignment: Alignment.topLeft,
              child: Text(
                widget.productName,
                style: const TextStyle(
                  fontStyle: FontStyle.italic,
                  fontSize: 60,
                  color: Colors.white,
                  fontFamily: 'Lora',
                ),
              ),
            ),
            const SizedBox(height: 10),
            const Align(
              alignment: Alignment.topLeft,
              child: Text(
                'Product Description',
                style: TextStyle(
                  fontStyle: FontStyle.italic,
                  fontWeight: FontWeight.bold,
                  decoration: TextDecoration.underline,
                  color: Colors.white,
                  fontFamily: 'Lora',
                  fontSize: 30,
                ),
              ),
            ),
            Align(
              alignment: Alignment.topLeft,
              child: Text(
                widget.productDes,
                style: const TextStyle(
                  fontSize: 20,
                  color: Colors.white,
                  fontFamily: 'Lora',
                ),
              ),
            ),
            const SizedBox(height: 110),
            Row(
              children: <Widget>[
                Text(
                  widget.productPrice,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 40,
                    fontFamily: 'Lora',
                  ),
                ),
                const SizedBox(width: 110),
                ElevatedButton(
                  style: const ButtonStyle(
                    backgroundColor: MaterialStatePropertyAll(Colors.grey),
                    foregroundColor: MaterialStatePropertyAll(Colors.white),
                    fixedSize: MaterialStatePropertyAll(
                      Size(120, 50),
                    ),
                  ),
                  onPressed: () => showDialog<String>(
                    context: context,
                    builder: (BuildContext context) => AlertDialog(
                      title: const Text('Order Menu'),
                      content:
                          const Text('Do you want to Buy this product'),
                      actions: <Widget>[
                        TextButton(
                          onPressed: () => Navigator.pop(context, 'Cancel'),
                          child: const Text('Cancel'),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pop(
                              context,'OK'
                            );
                            Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) {
                                return const OrderingScreen();
                              },
                            ),
                          );
                          },
                          child:const Text('OK'),
                        ),
                      ],
                    ),
                  ),
                  child: const Text(
                    'Order Now',
                    style: TextStyle(
                        color: Colors.white, fontFamily: 'Lora', fontSize: 10),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
