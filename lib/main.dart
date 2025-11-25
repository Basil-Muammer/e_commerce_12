// ignore_for_file: use_super_parameters, unused_import, duplicate_import

 import 'package:e_commerce_1/Pages/Login.dart';
import 'package:e_commerce_1/Pages/Details_screen.dart';
import 'package:e_commerce_1/Pages/Home.dart';
import 'package:e_commerce_1/Pages/VerifyEmailPage.dart';
import 'package:e_commerce_1/Provider/google_signin.dart';
import 'package:e_commerce_1/Shared/snackbar.dart';
import 'package:e_commerce_1/firebase_options.dart';
import 'package:e_commerce_1/Pages/checkout.dart';
import 'package:e_commerce_1/model/item.dart';
import 'package:flutter/material.dart';
import 'package:e_commerce_1/Pages/Register.dart';
import 'package:e_commerce_1/Pages/Details_screen.dart';
import 'package:provider/provider.dart';
import 'Provider/cart.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:image_picker/image_picker.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

// void main() {
//   runApp(const MyApp());
// }
class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) {
            return Cart();
          },
        ),
        ChangeNotifierProvider(
          create: (context) {
            return GoogleSignInProvider();
          },
        ),
      ],
      child: MaterialApp(
        title: "myApp",
        debugShowCheckedModeBanner: false,
        home: StreamBuilder(
          stream: FirebaseAuth.instance.authStateChanges(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(
                child: CircularProgressIndicator(color: Colors.white),
              );
            } else if (snapshot.hasError) {
              return showSnackBar(context, "Something went wrong");
            } else if (snapshot.hasData) {
              return VerifyEmailPage();
            } else {
              return Login();
            }
          },
        ),
      ),
    );
  }
}
