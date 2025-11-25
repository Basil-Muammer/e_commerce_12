// ignore_for_file: unused_label

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

class GoogleSignInProvider with ChangeNotifier {
  final googleSignIn = GoogleSignIn(scopes: ['email']);
  GoogleSignInAccount? _user;
  GoogleSignInAccount? get user => _user;

  Future<UserCredential?> googleLogin() async {
    try {
      // الخطوة 1: اختيار الحسابs
      ;

      final googleUser = await googleSignIn.signIn();
      if (googleUser == null) return null;
      ;

      // الخطوة 2: تأكد إن عنده إيميل
      if (googleUser.email.isEmpty) {
        
        throw FirebaseAuthException(
          code: 'missing-email',
          message: 'Google account has no associated email.',
        );
      }

      _user = googleUser;

      // الخطوة 3: الحصول على الرموز
      final googleAuth = await googleUser.authentication;

      // الخطوة 4: إنشاء بيانات الدخول
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // الخطوة 5: تسجيل الدخول في Firebase
      final userCredential = await FirebaseAuth.instance.signInWithCredential(
        credential,
      );

      // الخطوة 6: إعادة تحميل المستخدم للتأكد إن البيانات اكتملت
      await FirebaseAuth.instance.currentUser?.reload();

      notifyListeners();
      return userCredential;
    } catch (e) {
      print("Google sign-in error: $e");
      rethrow;
    }
  }

  Future<void> logout() async {
    await googleSignIn.disconnect();
    await FirebaseAuth.instance.signOut();
  }
}
