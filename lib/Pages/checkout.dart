import 'package:e_commerce_1/Provider/cart.dart';
import 'package:e_commerce_1/Shared/app%20bar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Checkout extends StatelessWidget {
  const Checkout({super.key});

  @override
  Widget build(BuildContext context) {
    final classInstancee = Provider.of<Cart>(context);
    return SafeArea(
      top:false,
      child: Scaffold(
        appBar: AppBar(
          iconTheme: const IconThemeData(
            color: Colors.white, // يخلي لون أيقونة الدراور أبيض
          ),
          backgroundColor: const Color.fromARGB(255, 76, 141, 95),

          title: Text(
            "Checkout",
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          actions: [ProductsAndPrice()],
        ),
        body: Column(
          children: [
            SingleChildScrollView(
              child: SizedBox(
                height: 600,
                child: ListView.builder(
                  padding: const EdgeInsets.all(8),
                  itemCount: (classInstancee.selectedProducts.length),
                  itemBuilder: (BuildContext context, int index) {
                    return Card(
                      child: ListTile(
                        subtitle: Text(
                          "${classInstancee.selectedProducts[index].price} - ${classInstancee.selectedProducts[index].location}",
                        ),
                        leading: CircleAvatar(
                          backgroundImage: AssetImage(
                            classInstancee.selectedProducts[index].imgPath,
                          ),
                        ),
                        title: Text(
                          classInstancee.selectedProducts[index].name,
                        ),
                        trailing: IconButton(
                          onPressed: () {
                            classInstancee.delete(
                              classInstancee.selectedProducts[index],
                            );
                          },
                          icon: Icon(Icons.remove),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            ElevatedButton.icon(
              onPressed: () {},
              icon: Icon(
                Icons.payment,
                color: Color.fromARGB(255, 255, 255, 255),
                size: 30,
              ),
              label: Text(
                "pay \$${classInstancee.price}",
                style: TextStyle(fontSize: 25, color: Colors.white),
              ),
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.all(
                  Color.fromARGB(255, 217, 0, 0),
                ),
                padding: MaterialStateProperty.all(EdgeInsets.all(12)),
                shape: MaterialStateProperty.all(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
