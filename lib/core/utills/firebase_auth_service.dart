

import 'package:firebase_auth/firebase_auth.dart';

import '../services/Snackbar_service.dart';

class FirebaseAuthService {


  static Future<bool> createAccount(String email, String password) async {
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return Future.value(true);
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        BotToastService.showErrorMessage("The password provided is too weak.");

        return Future.value(false);
      } else if (e.code == 'email-already-in-use') {
        BotToastService.showErrorMessage(
            'The account already exists for that email.');
        return Future.value(false);
      }
      return Future.value(false);
    } catch (e) {
      BotToastService.showErrorMessage('Something Went Wrong.');
      return Future.value(false);
    }
  }


  static Future<bool> login(String email, String password) async {
    try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: email,
          password: password
      );
      return Future.value(true);
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        BotToastService.showErrorMessage('No user found for that email.');
        return Future.value(false);
      } else if (e.code == 'invalid-credential') {
        BotToastService.showErrorMessage('Email or password is incorrect');
        return Future.value(false);
      }
      return Future.value(false);
    } catch (e) {
      BotToastService.showErrorMessage('Something Went Wrong..');
      return Future.value(false);
    }
  }







}