// ignore_for_file: camel_case_types, strict_top_level_inference

import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_commerce_1/Pages/Login.dart';
import 'package:e_commerce_1/Shared/data_from_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:image_picker/image_picker.dart';

class Profile_page extends StatefulWidget {
  const Profile_page({super.key});

  @override
  State<Profile_page> createState() => _Profile_pageState();
}

class _Profile_pageState extends State<Profile_page> {
  final credential = FirebaseAuth.instance.currentUser;
  File? imgPath;

  uploadImage2Screen() async {
    final pickedImg = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );
    try {
      if (pickedImg != null) {
        setState(() {
          imgPath = File(pickedImg.path);
        });
      } else {
        print("NO img selected");
      }
    } catch (e) {
      print("Error => $e");
    }
  }

  final users = FirebaseFirestore.instance.collection('Usersss');

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Scaffold(
        appBar: AppBar(
          iconTheme: const IconThemeData(
            color: Colors.white, // يخلي لون أيقونة الدراور أبيض
          ),
          actions: [
            Icon(Icons.logout, color: Colors.white, size: 25),
            TextButton(
              onPressed: () async {
                await FirebaseAuth.instance.signOut();
                if (!context.mounted) return;
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => Login()),
                );
              },
              child: Text(
                "Logout",
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),
          ],
          backgroundColor: Colors.green[400],
          title: Text(
            "Profile Page",
            style: TextStyle(
              fontSize: 25,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  padding: EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.grey,
                    // border: Border.all(color: const Color.fromARGB(255, 142, 142, 142)),
                  ),
                  child: Stack(
                    children: [
                      imgPath == null
                          ? CircleAvatar(
                              radius: 60,
                              backgroundColor: Colors.grey[400],
                              child: CircleAvatar(
                                radius: 80,
                                backgroundImage: AssetImage(
                                  "assets/imgs/avatar.png",
                                ),
                              ),
                            )
                          : ClipOval(
                              child: Image.file(
                                imgPath!,
                                width: 145,
                                height: 145,
                                fit: BoxFit.cover,
                              ),
                            ),

                      Positioned(
                        bottom: -10,
                        right: -10,

                        child: IconButton(
                          onPressed: () {
                            uploadImage2Screen();
                          },
                          icon: Icon(Icons.add_a_photo),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),
              Center(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.green[600],
                    borderRadius: BorderRadius.circular(20),
                  ),
                  alignment: Alignment.center,

                  //
                  height: 50,
                  width: 300,
                  child: Text(
                    "info from firebase auth",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 20),
                  Text(
                    "Email : ${credential!.email}",

                    style: TextStyle(fontSize: 15),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "Created date : ${DateFormat("MMMM d, y").format(credential!.metadata.creationTime!)}",
                    style: TextStyle(fontSize: 15),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "Last Signed in : ${DateFormat("MMMM d, y").format(credential!.metadata.lastSignInTime!)}",

                    style: TextStyle(fontSize: 15),
                  ),
                  // SizedBox(height: 10),
                  Center(
                    child: TextButton(
                      onPressed: () {
                        setState(() {
                          // CollectionReference users = FirebaseFirestore.instance
                          //     .collection('Usersss');
                          // final credential = FirebaseAuth.instance.currentUser;

                          // users.doc(credential!.uid).delete();
                          credential!.delete();
                          Navigator.pop(context);

                          // credential!.delete();

                          // Navigator.pop(context);
                          // Navigator.pushReplacement(
                          //   context,
                          //   MaterialPageRoute(builder: (_) => Login()),
                          // );
                        });
                      },
                      child: Text(
                        "Delete User",
                        style: TextStyle(fontSize: 20, color: Colors.red),
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                ],
              ),
              Center(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.green[600],
                    borderRadius: BorderRadius.circular(20),
                  ),
                  alignment: Alignment.center,

                  //
                  height: 50,
                  width: 300,
                  child: Text(
                    "info from firebase firestore",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 20),

                    GetDataFromFireStore(documentId: credential!.uid),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
