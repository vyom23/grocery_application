import 'package:flutter/material.dart';
import '../Products/product_screen.dart';
import '../models/product.dart';

class Vegetables extends StatefulWidget {
  const Vegetables({Key? key}) : super(key: key);

  @override
  State<Vegetables> createState() => _VegetablesState();
}

List<Product> products = [
  Product(
      category: 'Vegetable',
      img: 'images/potatovege.png',
      isFavorite: false,
      name: 'Potato',
      price: '₹30',
      productDes:'A potato has more potassium than a banana!'),
  Product(
      category: 'Vegetable',
      img: 'images/cabbagevege.png',
      isFavorite: false,
      name: 'Cabbage',
      price: '₹50',
      productDes: 'Cabbage is low in saturated fat and cholesterol.'),
  Product(
      category: 'Vegetable',
      img: 'images/onionvege.png',
      isFavorite: false,
      name: 'Onion',
      price: '₹30',
      productDes:'Onion can be baked,boiled,grilled,fried,roasted,sautéed,powdered,or eaten raw'),
  Product(
      category: 'Vegetable',
      img: 'images/cauliflowervege.png',
      isFavorite: false,
      name: 'Cauliflower',
      price: '₹40',
      productDes:'Cauliflower is white because its leaves shelter it from the sun,preventing the formation of chlorophyll.'),
  Product(
      category: 'Vegetable',
      img: 'images/capsicumvege.png',
      isFavorite: false,
      name: 'Capsicum',
      price: '₹40',
      productDes:'Capsicum has enough vitamin C to meet the daily needs of 10 people'),
  Product(
      category: 'Vegetable',
      img: 'images/peasvege.png',
      isFavorite: false,
      name: 'Peas',
      price: '₹20',
      productDes:'Peas are a good source of vitamin A,vitamin C,folate,thiamine(B1),iron and phosphorus.'),
];

class _VegetablesState extends State<Vegetables> {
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
                              img:product.img,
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
