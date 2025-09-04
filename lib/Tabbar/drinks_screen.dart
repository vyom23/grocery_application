import 'package:flutter/material.dart';
import '../Products/product_screen.dart';
import '../models/product.dart';

class Drinks extends StatefulWidget {
  const Drinks({Key? key}) : super(key: key);

  @override
  State<Drinks> createState() => _DrinksState();
}

List<Product> products = [
  Product(
      category: 'Drinks',
      img: 'images/monsterdrink.png',
      isFavorite: false,
      name: 'Monster',
      price: '₹115',
      productDes: 'A cold caffeinated drink'),
  Product(
      category: 'Drinks',
      img: 'images/redbulldrink.png',
      isFavorite: false,
      name: 'RedBull',
      price: '₹110',
      productDes: 'Good cafinated sugary drink'),
  Product(
      category: 'Drinks',
      img: 'images/teadrink.png',
      isFavorite: false,
      name: 'Tea',
      price: '₹120',
      productDes: 'There are around 3,000 different types of tea. '),
  Product(
      category: 'Drinks',
      img: 'images/coffeedrink.png',
      isFavorite: false,
      name: 'Coffee',
      price: '₹150',
      productDes: 'One cup of black coffee only has one calorie.'),
  Product(
      category: 'Drinks',
      img: 'images/tropicanadrink.png',
      isFavorite: false,
      name: 'Tropicana',
      price: '₹65',
      productDes: 'A good and healthy fruit juice'),
  Product(
      category: 'Drinks',
      img: 'images/bnaturaldrink.png',
      isFavorite: false,
      name: 'B-Natural',
      price: '₹60',
      productDes: 'A good and healthy fruit juice'),
];

class _DrinksState extends State<Drinks> {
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
                            fit: BoxFit.fitHeight,
                            height: 100,
                            width: 160,
                            image: AssetImage(product.img),
                          ),
                          ListTile(
                            title: Text(
                              product.name,
                              style: const TextStyle(fontSize: 15),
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
