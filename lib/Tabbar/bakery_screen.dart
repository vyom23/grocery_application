import 'package:flutter/material.dart';
import '../Products/product_screen.dart';
import '../models/product.dart';

class Bakery extends StatefulWidget {
  const Bakery({Key? key}) : super(key: key);

  @override
  State<Bakery> createState() => _BakeryState();
}

List<Product> products = [
  Product(
      category: 'Bakery',
      img: 'images/oreobakery.png',
      isFavorite: false,
      name: 'Oreo',
      price: '₹40',
      productDes: 'A good delicious cookie'),
  Product(
      category: 'Bakery',
      img: 'images/breadbakery.png',
      isFavorite: false,
      name: 'Bread',
      price: '₹40',
      productDes: 'Bread is low in calories.'),
  Product(
      category: 'Bakery',
      img: 'images/cakebakery.png',
      isFavorite: false,
      name: 'Cake',
      price: '₹330',
      productDes: 'A freshly made cake'),
  Product(
      category: 'Bakery',
      img: 'images/pasterybakery.png',
      isFavorite: false,
      name: 'Pastery',
      price: '₹80',
      productDes: 'Nice sweet pastery'),
  Product(
      category: 'Bakery',
      img: 'images/cupcakebakery.png',
      isFavorite: false,
      name: 'Cupcake',
      price: '₹85',
      productDes: 'Sweet cupcake'),
  Product(
      category: 'Bakery',
      img: 'images/doughnutbakery.png',
      isFavorite: false,
      name: 'Doughnut',
      price: '₹60',
      productDes: 'Nice fresh doughnut'),
];

class _BakeryState extends State<Bakery> {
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
                              productDes: product.productDes,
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
                              style: const TextStyle(fontSize: 17),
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
