import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:grocery_application/Tabbar/bakery_screen.dart';
import 'package:grocery_application/Tabbar/dairy_screen.dart';
import 'package:grocery_application/Tabbar/drinks_screen.dart';
import 'package:grocery_application/Tabbar/fruit_screen.dart';
import 'package:grocery_application/Tabbar/vegetable_screen.dart';

import '../Tabbar/allproduct_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);
  static const String id = 'home_screen';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin{
  final _auth = FirebaseAuth.instance;
  late User loggedInUser;
  late TabController tabController;



  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 6, vsync: this);
    getCurrentUser();
  }

  void getCurrentUser() async {
    try {
      final user = _auth.currentUser;
      if (user != null) {
        loggedInUser = user;
        (loggedInUser.email);
      }
    } catch (e) {
      (e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: DefaultTabController(
        initialIndex: 1,
        length: 6,
        child: Scaffold(
          appBar: AppBar(
            bottom: TabBar(
              indicatorColor:Colors.white,
              isScrollable: true,
              controller: tabController,
              tabs: const [
                Tab(text: 'All'),
                Tab(text: 'Fruit'),
                Tab(text: 'Vegetables'),
                Tab(text: 'Bakery'),
                Tab(text: 'Dairy'),
                Tab(text: 'Drinks'),
              ],
            ),
            title:const Align(
              alignment: Alignment.center,
              child:  Text(
                style: TextStyle(
                  fontSize: 50,
                  color: Color(0xFFFFFFFF),
                ),
                'Welcome',
              ),
            ),
            automaticallyImplyLeading: false,
            toolbarHeight: 250,
            backgroundColor: Colors.black,
            elevation: 0,
          ),
          backgroundColor: Colors.black,
          body: TabBarView(
            controller: tabController,
            children: const [
              Allproducts(),
              Fruits(),
              Vegetables(),
              Bakery(),
              Dairy(),
              Drinks(),
            ],
          ),
        ),
      ),
    );
  }
}
