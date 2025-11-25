// ignore_for_file: unused_field, unused_element

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class GetDataFromFireStore extends StatefulWidget {
  final String documentId;

  const GetDataFromFireStore({super.key, required this.documentId});

  @override
  State<GetDataFromFireStore> createState() => _GetDataFromFireStoreState();
}

class _GetDataFromFireStoreState extends State<GetDataFromFireStore> {
  final credential = FirebaseAuth.instance.currentUser;
  final users = FirebaseFirestore.instance.collection('Usersss');

  final _formKey = GlobalKey<FormState>();
  final dialogUserNameController = TextEditingController();
  final dialogGenderController = TextEditingController();
  final dialogPasswordController = TextEditingController();
  // final dialogemailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    CollectionReference users = FirebaseFirestore.instance.collection(
      'Usersss',
    );

    myDilog(Map data, dynamic mykey) {
      return showDialog(
        context: context,
        builder: (BuildContext context) {
          return Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(11),
            ),
            child: Container(
              padding: EdgeInsets.all(22),
              height: 200,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextFormField(
                    controller: dialogUserNameController,
                    maxLength: 50,
                    decoration: InputDecoration(hintText: " ${data[mykey]}"),
                  ),
                  SizedBox(height: 22),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      TextButton(
                        onPressed: () {
                          users.doc(credential!.uid).update({
                            mykey: dialogUserNameController.text,
                          });
                          setState(() {
                            Navigator.pop(context);
                          });
                        },
                        child: Text("Edit", style: TextStyle(fontSize: 22)),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text("Cancel", style: TextStyle(fontSize: 22)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      );
    }

    return FutureBuilder<DocumentSnapshot>(
      future: users.doc(widget.documentId).get(),
      builder:
          (BuildContext context, AsyncSnapshot<DocumentSnapshot> snapshot) {
            if (snapshot.hasError) {
              return Text("Something went wrong");
            }

            if (snapshot.hasData && !snapshot.data!.exists) {
              return Text("Document does not exist");
            }

            if (snapshot.connectionState == ConnectionState.done) {
              Map<String, dynamic> data =
                  snapshot.data!.data() as Map<String, dynamic>;
              return SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          " User Name: ${data['username']}",
                          style: TextStyle(fontSize: 15),
                        ),
                        Row(
                          children: [
                            IconButton(
                              onPressed: () {
                                myDilog(data, "username");
                              },
                              icon: Icon(Icons.edit, size: 18),
                            ),
                            IconButton(
                              onPressed: () {
                                setState(() {
                                  users.doc(credential!.uid).update({
                                    "username": FieldValue.delete(),
                                  });
                                });
                              },
                              icon: Icon(Icons.delete, size: 18),
                            ),
                          ],
                        ),
                      ],
                    ),
                    // SizedBox(height: 5),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          " Gender : ${data['gender']}",
                          style: TextStyle(fontSize: 15),
                        ),
                        Row(
                          children: [
                            IconButton(
                              onPressed: () {
                                myDilog(data, "gender");
                              },
                              icon: Icon(Icons.edit, size: 18),
                            ),
                            IconButton(
                              onPressed: () {
                                setState(() {
                                  users.doc(credential!.uid).update({
                                    "gender": FieldValue.delete(),
                                  });
                                });
                              },
                              icon: Icon(Icons.delete, size: 18),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 5),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          " Email: ${data['email']}",
                          style: TextStyle(fontSize: 15),
                        ),
                      ],
                    ),
                    SizedBox(height: 5),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          " Password: ${data['password']}",
                          style: TextStyle(fontSize: 15),
                        ),
                        IconButton(
                          onPressed: () {
                            myDilog(data, "password");
                          },
                          icon: Icon(Icons.edit, size: 18),
                        ),
                      ],
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        TextButton(
                          onPressed: () {
                            setState(() {
                              users.doc(credential!.uid).delete();
                            });
                          },
                          child: Text(
                            "Delete Data",
                            style: TextStyle(fontSize: 20, color: Colors.red),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            }

            return Text("loading");
          },
    );
  }
}
