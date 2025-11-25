// ignore_for_file: file_names, unused_local_variable, prefer_const_constructors_in_immutables, avoid_print, use_build_context_synchronously, non_constant_identifier_names, unnecessary_import, unused_import, strict_top_level_inference

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_commerce_1/Pages/Login.dart' show Login;
import 'package:e_commerce_1/Pages/VerifyEmailPage.dart';
import 'package:e_commerce_1/Shared/custom_textfield.dart';
import 'package:e_commerce_1/Shared/snackbar.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'dart:io';

class Register extends StatefulWidget {
  Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  File? imgPath;
  final _formKey = GlobalKey<FormState>();
  final userNameController = TextEditingController();
  final genderController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool isPasswordChar = false;
  bool isNumberChar = false;
  bool isUppercaseChar = false;
  bool isLowercaseChar = false;
  bool isSpecialChar = false;

  uploadImage2Screen(ImageSource source) async {
    final pickedImg = await ImagePicker().pickImage(source: source);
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
    if (!mounted) return;
    Navigator.pop(context);
  }

  showmodel() {
    return showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Container(
          padding: EdgeInsets.all(22),
          height: 170,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () async {
                  await uploadImage2Screen(ImageSource.camera);
                },
                child: Row(
                  children: [
                    Icon(Icons.camera, size: 30),
                    SizedBox(width: 11),
                    Text("From Camera", style: TextStyle(fontSize: 20)),
                  ],
                ),
              ),
              SizedBox(height: 22),
              GestureDetector(
                onTap: () {
                  uploadImage2Screen(ImageSource.gallery);
                },
                child: Row(
                  children: [
                    Icon(Icons.photo_outlined, size: 30),
                    SizedBox(width: 11),
                    Text("From Gallery", style: TextStyle(fontSize: 20)),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  onPasswordChaged(String Password) {
    isPasswordChar = false;
    isNumberChar = false;
    isUppercaseChar = false;
    isLowercaseChar = false;
    isSpecialChar = false;

    setState(() {
      if (Password.contains(RegExp(r'.{8,}'))) {
        isPasswordChar = true;
      }
      if (Password.contains(RegExp(r'[0-9]'))) {
        isNumberChar = true;
      }
      if (Password.contains(RegExp(r'[A-Z]'))) {
        isUppercaseChar = true;
      }
      if (Password.contains(RegExp(r'[a-z]'))) {
        isLowercaseChar = true;
      }
      if (Password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
        isSpecialChar = true;
      }
    });
  }

  bool isvisable = true;
  bool isLoading = false;
  Future<void> register() async {
    setState(() {
      isLoading = true;
    });
    final credential = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(
          email: emailController.text,
          password: passwordController.text,
        );
    CollectionReference users = FirebaseFirestore.instance.collection(
      'Usersss',
    );

    users
        .doc(credential.user!.uid)
        .set({
          'username': userNameController.text,
          "gender": genderController.text,
          'email': emailController.text,
          'password': passwordController.text,
        })
        .then((value) => print("User Added"))
        .catchError((error) => print("Failed to add user: $error"));

    if (emailController.text.isEmpty) {
      showSnackBar(context, "Email is required");
      setState(() {
        isLoading = false;
      });
      return;
    }

    if (passwordController.text.isEmpty) {
      showSnackBar(context, "Password is required");
      setState(() {
        isLoading = false;
      });
      return;
    }

    try {
      // لو الحساب اتعمل بنجاح
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("تم إنشاء الحساب بنجاح "),
          backgroundColor: Colors.green[400],
          // duration: Duration(days: 1),
          action: SnackBarAction(
            label: "close",
            textColor: Colors.white,
            onPressed: () {},
          ),
        ),
      );
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        showSnackBar(context, "The password provided is too weak.");
      } else if (e.code == 'email-already-in-use') {
        showSnackBar(context, "الإيميل مستخدم بالفعل");
      } else if (e.code == 'invalid-email') {
        showSnackBar(context, "صيغة الإيميل غير صحيحة");
      } else {
        showSnackBar(context, e.message ?? "حدث خطأ غير متوقع");
      }
    } catch (e) {
      showSnackBar(context, "خطأ: $e");
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  void dispose() {
    userNameController.dispose();
    genderController.dispose();
    emailController.dispose();
    passwordController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,

      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.green[400],
          title: Text(
            "Register",
            style: TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        body: Center(
          child: Padding(
            padding: EdgeInsets.all(33),
            child: SingleChildScrollView(
              child: Form(
                key: _formKey,

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: EdgeInsets.all(5),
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
                                showmodel();
                                // uploadImage2Screen();
                              },
                              icon: Icon(Icons.add_a_photo),
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 30),
                    TextFormField(
                      controller: userNameController,
                      keyboardType: TextInputType.text,
                      obscureText: false,
                      decoration: InputDecoration(
                        hintText: "Enter your Name",
                        suffix: Icon(Icons.person),

                        enabledBorder: OutlineInputBorder(
                          borderSide: Divider.createBorderSide(context),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.grey),
                        ),
                        // fillColor: Colors.red,
                        filled: true,
                        contentPadding: EdgeInsets.all(8),
                      ),
                    ),
                    SizedBox(height: 30),

                    TextFormField(
                      controller: genderController,
                      keyboardType: TextInputType.text,
                      obscureText: false,
                      decoration: InputDecoration(
                        hintText: "Male / Female ",
                        suffix: Icon(Icons.person),

                        enabledBorder: OutlineInputBorder(
                          borderSide: Divider.createBorderSide(context),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.grey),
                        ),
                        // fillColor: Colors.red,
                        filled: true,
                        contentPadding: EdgeInsets.all(8),
                      ),
                    ),

                    SizedBox(height: 30),

                    TextFormField(
                      validator: (email) {
                        return email!.contains(
                              RegExp(
                                r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
                              ),
                            )
                            ? null
                            : "Enter a valid email";
                      },
                      autovalidateMode: AutovalidateMode.onUserInteraction,

                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      obscureText: false,
                      decoration: InputDecoration(
                        hintText: "Enter your email",
                        suffix: Icon(Icons.email),
                        enabledBorder: OutlineInputBorder(
                          borderSide: Divider.createBorderSide(context),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.grey),
                        ),
                        // fillColor: Colors.red,
                        filled: true,
                        contentPadding: EdgeInsets.all(8),
                      ),
                    ),
                    SizedBox(height: 30),
                    TextFormField(
                      onChanged: (Password) {
                        setState(() {
                          onPasswordChaged(Password);
                        });
                      },
                      validator: (value) {
                        return value!.length < 8
                            ? "Enter at List 8 characters"
                            : null;
                      },
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      controller: passwordController,
                      keyboardType: TextInputType.text,
                      obscureText: isvisable ? true : false,
                      decoration: InputDecoration(
                        hintText: "Enter your password",
                        suffix: IconButton(
                          onPressed: () {
                            setState(() {
                              isvisable = !isvisable;
                            });
                          },
                          icon: isvisable
                              ? Icon(Icons.visibility)
                              : Icon(Icons.visibility_off),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: Divider.createBorderSide(context),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.grey),
                        ),
                        // fillColor: Colors.red,
                        filled: true,
                        contentPadding: EdgeInsets.all(8),
                      ),
                    ),
                    SizedBox(height: 10),

                    Row(
                      children: [
                        Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isPasswordChar ? Colors.green : Colors.white,

                            border: Border.all(color: Colors.grey.shade400),
                          ),

                          child: Icon(
                            Icons.check,
                            size: 15,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(width: 10),
                        Text("At least 8 characters"),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isNumberChar ? Colors.green : Colors.white,

                            border: Border.all(color: Colors.grey.shade400),
                          ),

                          child: Icon(
                            Icons.check,
                            size: 15,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(width: 10),
                        Text("At least 1 number"),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isUppercaseChar
                                ? Colors.green
                                : Colors.white,

                            border: Border.all(color: Colors.grey.shade400),
                          ),

                          child: Icon(
                            Icons.check,
                            size: 15,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(width: 10),
                        Text("Has Uppercase"),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isLowercaseChar
                                ? Colors.green
                                : Colors.white,

                            border: Border.all(color: Colors.grey.shade400),
                          ),

                          child: Icon(
                            Icons.check,
                            size: 15,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(width: 10),
                        Text("Has Lowercase"),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isSpecialChar ? Colors.green : Colors.white,

                            border: Border.all(color: Colors.grey.shade400),
                          ),

                          child: Icon(
                            Icons.check,
                            size: 15,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(width: 10),
                        Text("Has Special Character(!@#\$%^&*(),.?\":{}|<>)"),
                      ],
                    ),
                    SizedBox(height: 10),

                    SizedBox(height: 30),

                    ElevatedButton(
                      onPressed: () async {
                        if (_formKey.currentState!.validate()) {
                          await register();
                          if (!mounted) return;
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute<void>(
                              builder: (context) => VerifyEmailPage(),
                            ),
                          );
                        } else {
                          showSnackBar(context, "ERROR");
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green[500],
                        padding: EdgeInsets.symmetric(
                          horizontal: 30,
                          vertical: 15,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        textStyle: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      child: isLoading
                          ? CircularProgressIndicator(color: Colors.white)
                          : Text(
                              "Register",
                              style: TextStyle(color: Colors.white),
                            ),
                    ),
                    SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Don't have an account?",
                          style: TextStyle(color: Colors.black, fontSize: 18),
                        ),
                        SizedBox(width: 7),
                        GestureDetector(
                          onTap: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute<void>(
                                builder: (context) => Login(),
                              ),
                            );
                          },
                          child: Text(
                            "Sign in",
                            style: TextStyle(
                              color: const Color.fromARGB(255, 40, 115, 255),
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
