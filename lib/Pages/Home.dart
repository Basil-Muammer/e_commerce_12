// ignore_for_file: file_names, sort_child_properties_last

import 'package:e_commerce_1/Pages/Details_screen.dart';
import 'package:e_commerce_1/Pages/Login.dart';
import 'package:e_commerce_1/Pages/Profile_page.dart';
import 'package:e_commerce_1/Pages/checkout.dart';
import 'package:e_commerce_1/Provider/cart.dart';
import 'package:e_commerce_1/Shared/app%20bar.dart';
import 'package:e_commerce_1/model/item.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Home extends StatelessWidget {
  Home({super.key});

  final userrr = FirebaseAuth.instance.currentUser;

  @override
  Widget build(BuildContext context) {
    final classInstancee = Provider.of<Cart>(context);

    return SafeArea(
      top: false,
      child: Scaffold(
        drawer: Drawer(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  UserAccountsDrawerHeader(
                    currentAccountPictureSize: const Size.square(70.0),
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage("assets/imgs/2.jpeg"),
                        fit: BoxFit.cover,
                      ),
                    ),
                    accountName: Text(
                      userrr!.displayName ??
                          userrr?.email?.split('@')[0] ??
                          "User",
                      style: const TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    accountEmail: Text(
                      userrr?.email ?? "No Email",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    currentAccountPicture: CircleAvatar(
                      radius: 55,
                      backgroundImage: userrr?.photoURL != null
                          ? NetworkImage(userrr!.photoURL!)
                          : const AssetImage('assets/imgs/4.jpeg')
                                as ImageProvider,
                    ),
                  ),
                  const SizedBox(height: 10),

                  ListTile(
                    title: const Text("Home"),
                    leading: const Icon(Icons.home),
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute<void>(builder: (context) => Home()),
                      );
                    },
                  ),

                  ListTile(
                    title: const Text("My products"),
                    leading: const Icon(Icons.add_shopping_cart),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (context) => Checkout(),
                        ),
                      );
                    },
                  ),

                  ListTile(
                    title: const Text("About"),
                    leading: const Icon(Icons.help_center),
                    onTap: () {},
                  ),

                  ListTile(
                    title: const Text("profile page"),
                    leading: const Icon(Icons.person),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (context) => Profile_page(),
                        ),
                      );
                    },
                  ),

                  ListTile(
                    title: const Text("Logout"),
                    leading: const Icon(Icons.exit_to_app),
                    onTap: () async {
                      await FirebaseAuth.instance.signOut();
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => Login()),
                      );
                    },
                  ),
                ],
              ),
              Container(
                margin: const EdgeInsets.only(bottom: 20),
                child: GestureDetector(
                  onTap: () {},
                  child: const Text(
                    "Developed by Buildify © 2025 ",
                    textAlign: TextAlign.end,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
        appBar: AppBar(
          iconTheme: const IconThemeData(color: Colors.white),
          backgroundColor: const Color.fromARGB(255, 76, 141, 95),
          title: const Text(
            "Home",
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          actions: const [ProductsAndPrice()],
        ),
        body: Padding(
          padding: const EdgeInsets.all(12),
          child: GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 6 / 6,
              crossAxisSpacing: 10,
              mainAxisSpacing: 12,
            ),
            itemCount: items.length,
            itemBuilder: (BuildContext context, int index) {
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (context) => Details(product: items[index]),
                    ),
                  );
                },
                child: GridTile(
                  child: Stack(
                    children: [
                      Positioned(
                        top: -20,
                        bottom: 10,
                        right: -20,
                        left: -20,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(30),
                          child: Image.asset(
                            items[index].imgPath,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ],
                  ),
                  footer: GridTileBar(
                    backgroundColor: Color.fromARGB(66, 73, 127, 110),
                    trailing: IconButton(
                      color: Color.fromARGB(255, 62, 94, 70),
                      onPressed: () {
                        classInstancee.add(items[index]);
                      },
                      icon: Icon(Icons.add),
                    ),
                    leading: Text("\$${items[index].price}"),
                    title: Text(""),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
