// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, use_build_context_synchronously

import 'dart:async';
import 'package:e_commerce_1/Pages/Home.dart';
import 'package:e_commerce_1/Shared/snackbar.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class VerifyEmailPage extends StatefulWidget {
  const VerifyEmailPage({super.key});

  @override
  State<VerifyEmailPage> createState() => _VerifyEmailPageState();
}

class _VerifyEmailPageState extends State<VerifyEmailPage> {
  bool isEmailVerified = false;
  bool canResendEmail = false;
  bool isSending = false;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    checkVerification();
  }

  void checkVerification() async {
    final user = FirebaseAuth.instance.currentUser;

    // ✅ تأكد أن المستخدم موجود وله إيميل
    if (user == null) {
      showSnackBar(context, "No user found, please login again.");
      Navigator.pop(context);
      return;
    }

    isEmailVerified = user.emailVerified;

    // ✅ لو المستخدم سجل بحساب Google فغالبًا إيميله مفعل مسبقًا
    if (user.providerData.any((p) => p.providerId == 'google.com')) {
      setState(() => isEmailVerified = true);
      return;
    }

    // ✅ لو ما متحقق، ابعت الإيميل
    if (!isEmailVerified) {
      await sendVerificationEmail();

      // ✅ كل 10 ثواني نتحقق
      timer = Timer.periodic(Duration(seconds: 10), (_) async {
        try {
          await FirebaseAuth.instance.currentUser?.reload();
          final newUser = FirebaseAuth.instance.currentUser;

          if (newUser != null && newUser.emailVerified) {
            setState(() => isEmailVerified = true);
            timer?.cancel();
          }
        } catch (e) {
          print("Error reloading user: $e");
        }
      });
    }
  }

  Future<void> sendVerificationEmail() async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null || user.email == null) {
        showSnackBar(context, "No email found for this account.");
        return;
      }

      setState(() => isSending = true);
      await user.sendEmailVerification();

      showSnackBar(context, "Verification email sent successfully.");

      setState(() {
        canResendEmail = false;
        isSending = false;
      });

      await Future.delayed(Duration(seconds: 5));
      if (mounted) setState(() => canResendEmail = true);
    } catch (e) {
      setState(() => isSending = false);
      showSnackBar(context, "ERROR : ${e.toString()}");
    }
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return isEmailVerified
        ? Home()
        : SafeArea(
          top: false,
          child: Scaffold(
              appBar: AppBar(
                title: Text("Verify Email"),
                elevation: 0,
                backgroundColor: Colors.green[400],
              ),
              body: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "A verification email has been sent to your email.\nPlease check your inbox.",
                      style: TextStyle(fontSize: 20, color: Colors.black),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 25),
          
                    isSending
                        ? CircularProgressIndicator(color: Colors.green[500])
                        : ElevatedButton(
                            onPressed:
                                canResendEmail ? sendVerificationEmail : null,
                            style: ButtonStyle(
                              backgroundColor: MaterialStateProperty.all(
                                Colors.green[500],
                              ),
                              padding: MaterialStateProperty.all(
                                EdgeInsets.all(12),
                              ),
                              shape: MaterialStateProperty.all(
                                RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                            ),
                            child: Text(
                              canResendEmail ? "Resend Email" : "Please wait...",
                              style: TextStyle(fontSize: 20, color: Colors.white),
                            ),
                          ),
          
                    SizedBox(height: 20),
          
                    ElevatedButton(
                      onPressed: () async {
                        await FirebaseAuth.instance.signOut();
                        Navigator.pop(context);
                      },
                      style: ButtonStyle(
                        backgroundColor: MaterialStateProperty.all(
                          Colors.red[400],
                        ),
                        padding: MaterialStateProperty.all(EdgeInsets.all(12)),
                        shape: MaterialStateProperty.all(
                          RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                      child: Text(
                        "Cancel",
                        style: TextStyle(fontSize: 20, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        );
  }
}
