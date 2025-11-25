// import 'package:e_commerce_1/Pages/Details_screen.dart';
import 'package:e_commerce_1/Pages/checkout.dart';
import 'package:e_commerce_1/Provider/cart.dart';
// import 'package:e_commerce_1/model/item.dart';
// import 'package:e_commerce_1/model/item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// import 'package:flutter/material.dart';

class ProductsAndPrice extends StatelessWidget {
  const ProductsAndPrice({super.key});

  @override
  Widget build(BuildContext context) {
    final classInstancee = Provider.of<Cart>(context);
    return Stack(
      children: [
        IconButton(
          padding: EdgeInsets.fromLTRB(10, 10, 10, 10),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute<void>(builder: (context) => Checkout()),
            );
          },
          icon: Icon(
            Icons.shopping_cart_checkout_outlined,
            color: Colors.white,
            size: 30,
          ),
        ),

        Container(
          padding: EdgeInsets.all(3),

          decoration: BoxDecoration(
            color: Color.fromARGB(211, 164, 255, 193),
            shape: BoxShape.circle,
            
          ),

          child: Text(
            textAlign: TextAlign.left,
            "${classInstancee.selectedProducts.length}",
            style: TextStyle(color: Color.fromARGB(210, 0, 0, 0), fontSize: 10,fontWeight: FontWeight.bold),
          ),
        ),

        Padding(
          padding: const EdgeInsets.only(
            top: 15,
            left: 40,
            right: 25,
            bottom: 15,
          ),
          child: Text(
            "\$ ${classInstancee.price}",
            style: TextStyle(fontSize: 18, color: Colors.white),
          ),
        ),
      ],
    );
  }
}
