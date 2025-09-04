import 'package:flutter/material.dart';
import '../Products/product_screen.dart';
import '../models/product.dart';

class Dairy extends StatefulWidget {
  const Dairy({Key? key}) : super(key: key);

  @override
  State<Dairy> createState() => _DairyState();
}

List<Product> products = [
  Product(
      category: 'Dairy',
      img: 'images/milkdairy.png',
      isFavorite: false,
      name: 'Milk',
      price: '₹23',
      productDes: 'World milk day is celebrated on 1st June in entire world.'),
  Product(
      category: 'Dairy',
      img: 'images/butterdairy.png',
      isFavorite: false,
      name: 'Butter',
      price: '₹50',
      productDes: 'Freshy made butter'),
  Product(
    category: 'Dairy',
    img: 'images/gheedairy.png',
    isFavorite: false,
    name: 'Ghee',
    price: '₹150',
    productDes: 'Nice botteled ghee',
  ),
  Product(
      category: 'Dairy',
      img: 'images/paneerdairy.png',
      isFavorite: false,
      name: 'Paneer',
      price: '₹30',
      productDes: 'Freshly made paneer'),
  Product(
      category: 'Dairy',
      img: 'images/Cheesedairy.png',
      isFavorite: false,
      name: 'Cheese',
      price: '₹50',
      productDes: 'There are around 2,000 varieties of cheese'),
  Product(
      category: 'Dairy',
      img: 'images/yogurtdairy.png',
      isFavorite: false,
      name: 'Yogurt',
      price: '₹15',
      productDes: 'Nice sweet yogurt'),
];

class _DairyState extends State<Dairy> {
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
