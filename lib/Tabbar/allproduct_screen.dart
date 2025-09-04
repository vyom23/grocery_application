import 'package:flutter/material.dart';
import '../models/product.dart';
import 'package:grocery_application/Products/product_screen.dart';

class Allproducts extends StatefulWidget {
  const Allproducts({Key? key}) : super(key: key);

  @override
  State<Allproducts> createState() => _AllproductsState();
}

List<Product> products = [
  Product(
      category: 'Fruit',
      img: 'images/applefruit.png',
      isFavorite: false,
      name: 'Apple',
      price: '₹100',
      productDes:'Apples are a great source of the fiber pectin.One apple has five grams of fiber.'
  ),
  Product(
      category: 'Fruit',
      img: 'images/bananafruit.png',
      isFavorite: false,
      name: 'Banana',
      price: '₹70',
      productDes:'A banana is not a fruit,it is a herb!'),
  Product(
      category: 'Vegetable',
      img: 'images/potatovege.png',
      isFavorite: false,
      name: 'Potato',
      price: '₹30',
      productDes:'A potato has more potassium than a banana!'),
  Product(
      category: 'Bakery',
      img: 'images/breadbakery.png',
      isFavorite: false,
      name: 'Bread',
      price: '₹40',
      productDes:'Bread is low in calories.'),
  Product(
      category: 'Dairy',
      img: 'images/milkdairy.png',
      isFavorite: false,
      name: 'Milk',
      price: '₹23',
      productDes:'World milk day is celebrated on 1st June in entire world.'),
  Product(
      category: 'Drinks',
      img: 'images/monsterdrink.png',
      isFavorite: false,
      name: 'Monster',
      price: '₹115',
      productDes:'A cold caffeinated drink'),
  Product(
      category: 'Fruit',
      img: 'images/cherryfruit.png',
      isFavorite: false,
      name: 'Cherry',
      price: '₹80',
      productDes:'Cherries are jam-packed with antioxidants,vitamins and minerals that are good for your health.'),
  Product(
      category: 'Fruit',
      img: 'images/grapesfruit.png',
      isFavorite: false,
      name: 'Grapes',
      price: '₹50',
      productDes:'Grapes Have Been Around for 65 Million Years.'),
  Product(
      category: 'Fruit',
      img: 'images/orangefruit.png',
      isFavorite: false,
      name: 'Orange',
      price: '₹40',
      productDes:'Oranges are technically a berry!'),
  Product(
      category: 'Fruit',
      img: 'images/pineapplefruit.png',
      isFavorite: false,
      name: 'Pineapple',
      price: '₹90',
      productDes:'Only one pineapple is produced by a single plant in a single season'),
  Product(
      category: 'Vegetable',
      img: 'images/cabbagevege.png',
      isFavorite: false,
      name: 'Cabbage',
      price: '₹50',
      productDes:'Cabbage is low in saturated fat and cholesterol.'),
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
      productDes: 'Cauliflower is white because its leaves shelter it from the sun,preventing the formation of chlorophyll.'),
  Product(
      category: 'Vegetable',
      img: 'images/capsicumvege.png',
      isFavorite: false,
      name: 'Capsicum',
      price: '₹40',
      productDes: 'Capsicum has enough vitamin C to meet the daily needs of 10 people'),
  Product(
      category: 'Vegetable',
      img: 'images/peasvege.png',
      isFavorite: false,
      name: 'Peas',
      price: '₹20',
      productDes: 'Peas are a good source of vitamin A,vitamin C,folate,thiamine(B1),iron and phosphorus.'),
  Product(
      category: 'Bakery',
      img: 'images/oreobakery.png',
      isFavorite: false,
      name: 'Oreo',
      price: '₹40',
      productDes: 'A good delicious cookie'),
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

class _AllproductsState extends State<Allproducts> {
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
              Productcard(
                colour: const Color(0xFF1D1E33),
                tiledata: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Container(
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(
                          'images/allproducts.jpg',
                        ),
                        fit: BoxFit.fitWidth,
                      ),
                    ),
                    child: const Center(
                      child: ListTile(
                        title: Text(
                          textAlign: TextAlign.center,
                          "Discount",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 40,
                          ),
                        ),
                        subtitle: Text(
                          textAlign: TextAlign.center,
                          "On the first purchase",
                          style: TextStyle(fontSize: 15, color: Colors.white),
                        ),
                        trailing: Text(
                          textAlign: TextAlign.center,
                          '20%',
                          style: TextStyle(color: Colors.white, fontSize: 50),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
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
                            title: FittedBox(
                              child: Text(
                                product.name,
                                style:
                                    const TextStyle(fontSize: Checkbox.width),
                              ),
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

