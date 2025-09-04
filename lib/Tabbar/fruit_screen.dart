import 'package:flutter/material.dart';
import '../models/product.dart';
import 'package:grocery_application/Products/product_screen.dart';

class Fruits extends StatefulWidget {
  const Fruits({Key? key}) : super(key: key);

  @override
  State<Fruits> createState() => _FruitsState();
}

List<Product> products = [
  Product(
      category: 'Fruit',
      img: 'images/applefruit.png',
      isFavorite: false,
      name: 'Apple',
      price: '₹100',
      productDes: 'Apples are a great source of the fiber pectin. One apple has five grams of fiber.'),
  Product(
      category: 'Fruit',
      img: 'images/bananafruit.png',
      isFavorite: false,
      name: 'Banana',
      price: '₹70',
      productDes: 'A banana is not a fruit, it is a herb!'),
  Product(
      category: 'Fruit',
      img: 'images/cherryfruit.png',
      isFavorite: false,
      name: 'Cherry',
      price: '₹80',
      productDes:
      'Cherries are jam-packed with antioxidants, vitamins and minerals that are good for your health.'),
  Product(
      category: 'Fruit',
      img: 'images/grapesfruit.png',
      isFavorite: false,
      name: 'Grapes',
      price: '₹50',
      productDes: 'Grapes Have Been Around for 65 Million Years.'),
  Product(
      category: 'Fruit',
      img: 'images/orangefruit.png',
      isFavorite: false,
      name: 'Orange',
      price: '₹40',
      productDes: 'Oranges are technically a berry!'),
  Product(
      category: 'Fruit',
      img: 'images/pineapplefruit.png',
      isFavorite: false,
      name: 'Pineapple',
      price: '₹90',
      productDes: 'Only one pineapple is produced by a single plant in a single season'),
];

class _FruitsState extends State<Fruits> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Scaffold(
        backgroundColor: Colors.black,
        body: SingleChildScrollView(
          primary: true,
          child: Column(
            children: <Widget>[
              const SizedBox(
                height: 10,
              ),
              GridView.builder(
                itemCount: products.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  mainAxisExtent: 240,
                  crossAxisCount: 2,
                  mainAxisSpacing: 20,
                  crossAxisSpacing: 15,
                ),
                itemBuilder: (context, index) {
                  var product = products[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return Productscreen(
                              productName: product.name,
                              productDes:product.productDes,
                              img: product.img,
                              productPrice: product.price,
                            );
                          },
                        ),
                      );
                    },
                    child: Productcard(
                      colour: const Color(0xFF1D1E33),
                      tiledata: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: <Widget>[
                          IconButton(
                            onPressed: () {
                              setState(
                                () {
                                  product.isFavorite = !product.isFavorite;
                                },
                              );
                            },
                            icon: Icon(
                              size: 35,
                              product.isFavorite
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: Colors.red,
                            ),
                          ),
                          Image(
                            fit: BoxFit.contain,
                            height: 100,
                            width: 160,
                            image: AssetImage(product.img),
                          ),
                          ListTile(
                            title: Text(
                              product.name,
                              style: const TextStyle(fontSize: 20),
                            ),
                            subtitle: Text(
                              product.category,
                              style: const TextStyle(fontSize: 10),
                            ),
                            isThreeLine: true,
                            textColor: Colors.white,
                            trailing: Text(
                              product.price,
                              style: const TextStyle(fontSize: 20),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}

class Productcard extends StatelessWidget {
  const Productcard({super.key, required this.colour, required this.tiledata});

  final Color colour;
  final Widget tiledata;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 240,
      decoration: BoxDecoration(
        color: colour,
        borderRadius: BorderRadius.circular(10),
      ),
      child: tiledata,
    );
  }
}
