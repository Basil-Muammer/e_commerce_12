// ignore_for_file: prefer_const_constructors_in_immutables

// import 'package:e_commerce_1/Provider/cart.dart';
import 'package:e_commerce_1/model/item.dart';
import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
import 'package:e_commerce_1/Shared/app%20bar.dart';

class Details extends StatefulWidget {
  final Item product;
  Details({super.key, required this.product});

  @override
  State<Details> createState() => _DetailsState();
}

class _DetailsState extends State<Details> {
  bool isShowmore = true;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top:false,
      child: Scaffold(
        appBar: AppBar(
          iconTheme: const IconThemeData(
            color: Colors.white, // يخلي لون أيقونة الدراور أبيض
          ),
          actions: [
            ProductsAndPrice(), // استبدال الكود القديم بهذا الكود الجديد
            // Stack(
            //   children: [
            //     IconButton(
            //       onPressed: () {},
            //       icon: Icon(
            //         Icons.shopping_cart_checkout_outlined,
            //         color: Colors.white,
            //         size: 30,
            //       ),
            //     ),
            //     Container(
            //       padding: EdgeInsets.all(5),

            //       decoration: BoxDecoration(
            //         color: Color.fromARGB(211, 164, 255, 193),
            //         shape: BoxShape.circle,
            //       ),
            //       child: Text(
            //         "8",
            //         style: TextStyle(
            //           color: Color.fromARGB(210, 0, 0, 0),
            //           fontSize: 18,
            //         ),
            //       ),
            //     ),
            //   ],
            // ),

            // Padding(
            //   padding: const EdgeInsets.only(right: 20),
            //   child: Text(
            //     "\$ 13",
            //     style: TextStyle(fontSize: 18, color: Colors.white),
            //   ),
            // ),
          ],
          backgroundColor: const Color.fromARGB(255, 76, 141, 95),
          title: Text(
            "details Screen",
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),

        body: SingleChildScrollView(
          child: Column(
            children: [
              Image.asset(
                widget.product.imgPath,
                height: 400,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              SizedBox(height: 20),
              Text(
                "\$ ${widget.product.price}",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Container(
                    margin: EdgeInsets.only(left: 5),
                    decoration: ShapeDecoration(
                      color: Colors.red[300],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                    width: 40,
                    height: 20,

                    child: Text("New", textAlign: TextAlign.center),
                  ),
                  Row(
                    children: [
                      Icon(
                        Icons.star,
                        color: const Color.fromARGB(255, 255, 191, 0),
                      ),
                      Icon(
                        Icons.star,
                        color: const Color.fromARGB(255, 255, 191, 0),
                      ),
                      Icon(
                        Icons.star,
                        color: const Color.fromARGB(255, 255, 191, 0),
                      ),
                      Icon(
                        Icons.star,
                        color: const Color.fromARGB(255, 255, 191, 0),
                      ),
                      Icon(
                        Icons.star,
                        color: const Color.fromARGB(255, 255, 191, 0),
                      ),
                    ],
                  ),
                  SizedBox(width: 90),
                  Row(
                    children: [
                      Icon(
                        Icons.edit_location,
                        color: const Color.fromARGB(255, 201, 45, 34),
                        size: 25,
                      ),
                      SizedBox(width: 3),
                      Text(
                        widget.product.location,
                        style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(width: 10),
              Padding(
                padding: EdgeInsets.only(top: 20, left: 5),
                child: SizedBox(
                  width: double.infinity,
                  child: Text(
                    "Details :",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.start,
                  ),
                ),
              ),
              SizedBox(height: 10),
              Text(
                "Flowers, also known as blossoms and blooms, are the reproductive structures of flowering plants. Typically, they are structured in four circular levels around the end of a stalk. These include: sepals, which are modified leaves that support the flower; petals, often designed to attract pollinators; male stamens, where pollen is presented; and female gynoecia, where pollen is received and its movement is facilitated to the egg. When flowers are arranged in a group, they are known collectively as an inflorescence.The development of flowers is a complex and important part in the life cycles of flowering plants. In most plants, flowers are able to produce sex cells of both sexes. Pollen, which can produce the male sex cells, is transported between the male and female parts of flowers in pollination. Pollination can occur between different plants, as in cross-pollination, or between flowers on the same plant or even the same flower, as in self-pollination. Pollen movement may be caused by animals, such as birds and insects, or non-living things like wind and water. The colour and structure of flowers assist in the pollination process.",
                style: TextStyle(fontSize: 18),
                textAlign: TextAlign.justify,
                maxLines: isShowmore ? 3 : null,
                overflow: TextOverflow.fade,
              ),
              TextButton(
                onPressed: () {
                  setState(() {
                    isShowmore = !isShowmore;
                  });
                },
                child: Text(
                  isShowmore ? "Show more" : "show less",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
