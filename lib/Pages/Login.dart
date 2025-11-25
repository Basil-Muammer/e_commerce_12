// ignore_for_file: use_build_context_synchronously, prefer_const_constructors

import 'package:e_commerce_1/Pages/ForgotPassword.dart';
import 'package:e_commerce_1/Pages/Home.dart';
import 'package:e_commerce_1/Pages/Register.dart';
import 'package:e_commerce_1/Pages/VerifyEmailPage.dart';
import 'package:e_commerce_1/Provider/google_signin.dart';
import 'package:e_commerce_1/Shared/snackbar.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool isLoading = false;
  bool isVisible = true;

  Future<void> signIn() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (email.isEmpty) {
      showSnackBar(context, "Email is required");
      return;
    }
    if (password.isEmpty) {
      showSnackBar(context, "Password is required");
      return;
    }

    setState(() => isLoading = true);

    try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = credential.user;

      if (user == null) {
        showSnackBar(context, "Login failed. Try again.");
      } else if (!user.emailVerified) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => VerifyEmailPage()),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => Home()),
        );
      }
    } on FirebaseAuthException catch (e) {
      if (e.code == 'network-request-failed') {
        showSnackBar(context, "Check your internet connection");
      } else if (e.code == 'invalid-credential') {
        showSnackBar(context, "Invalid email or password");
      } else if (e.code == 'user-not-found') {
        showSnackBar(context, "No user found for that email");
      } else if (e.code == 'wrong-password') {
        showSnackBar(context, "Incorrect password");
      } else {
        showSnackBar(context, "Error: ${e.code}");
      }
    } on PlatformException catch (e) {
      showSnackBar(context, "Error: ${e.message}");
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final googleProvider = Provider.of<GoogleSignInProvider>(context);

    return SafeArea(
      top: false,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.green[400],
          title: Text(
            "Login",
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        body: Center(
          child: Padding(
            padding: EdgeInsets.all(33),
            child: Form(
              key: _formKey,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextFormField(
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "Enter your email";
                        }
                        if (!RegExp(r"^[^@]+@[^@]+\.[^@]+").hasMatch(value)) {
                          return "Enter a valid email";
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        hintText: "Enter your email",
                        suffixIcon: Icon(Icons.email),
                        border: OutlineInputBorder(),
                        filled: true,
                      ),
                    ),
                    SizedBox(height: 20),
                    TextFormField(
                      controller: passwordController,
                      obscureText: isVisible,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Enter your password";
                        }
                        if (value.length < 8) {
                          return "At least 8 characters required";
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        hintText: "Enter your password",
                        suffixIcon: IconButton(
                          icon: Icon(
                            isVisible ? Icons.visibility : Icons.visibility_off,
                          ),
                          onPressed: () =>
                              setState(() => isVisible = !isVisible),
                        ),
                        border: OutlineInputBorder(),
                        filled: true,
                      ),
                    ),
                    SizedBox(height: 25),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green[500],
                        padding: EdgeInsets.symmetric(
                          vertical: 8,
                          horizontal: 40,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      onPressed: () async {
                        if (_formKey.currentState!.validate()) {
                          await signIn();
                        }
                      },
                      child: isLoading
                          ? CircularProgressIndicator(color: Colors.white)
                          : Text(
                              "Sign in",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 30,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                    SizedBox(height: 15),
                    TextButton(
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => Forgotpassword()),
                      ),
                      child: Text(
                        "Forgot Password?",
                        style: TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.bold,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                    SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Don't have an account? "),
                        GestureDetector(
                          onTap: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (_) => Register()),
                            );
                          },
                          child: Text(
                            "Register",
                            style: TextStyle(
                              color: Colors.blue,
                              fontWeight: FontWeight.bold,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 25),
                    Row(
                      children: [
                        Expanded(child: Divider(color: Colors.black54)),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Text("OR"),
                        ),
                        Expanded(child: Divider(color: Colors.black54)),
                      ],
                    ),
                    SizedBox(height: 25),
                    Center(
                      child: GestureDetector(
                        onTap: () async {
                          try {
                            final user = await googleProvider.googleLogin();

                            // ✅ لو المستخدم لغى اختيار الحساب أو العملية فشلت
                            if (user == null) {
                              showSnackBar(context, "لم يتم اختيار أي حساب");
                              return; // ما تعمل أي حاجة
                            }

                            if (!mounted) return;

                            // ✅ لو تم تسجيل الدخول فعلاً
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (_) => Home()),
                            );
                          } catch (e) {
                            showSnackBar(context, "Google sign-in failed");
                          }
                        },

                        child: Container(
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.red, width: 1.2),
                          ),
                          child: SvgPicture.asset(
                            "assets/icons/google-plus.svg",
                            color: Colors.red,
                            height: 45,
                          ),
                        ),
                      ),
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
