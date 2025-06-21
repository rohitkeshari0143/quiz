import 'dart:developer';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codekameleon/features/home/home_screen.dart';

import 'package:codekameleon/model/user_model.dart';
import 'package:codekameleon/preferences/preferences.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../constant/app_strings.dart';
import '../features/auth/auth_screen.dart';

class UserProvider extends ChangeNotifier {
  UserProvider._internal();
  static final UserProvider _instance = UserProvider._internal();
  factory UserProvider() => _instance;

  late UserModel user;

  void initUserAndNavigate(BuildContext context, UserModel? userModel) {
    if (userModel != null) {
      user = userModel;

      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (context) => const HomeScreen()));
    } else {
      //TODO: show snackBar that user does not exist
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (context) => const AuthScreen()));
    }
  }

  Future<void> signOut(BuildContext context) async {
    //updating user data isOnline to false and the lastSeenAt when the user logs out -MG
    final user = FirebaseAuth.instance.currentUser;
    if(user != null){
      await FirebaseFirestore.instance.collection('users').doc(user.uid).update({'isOnline': false , 'lastSeenAt': DateTime.now().toIso8601String()});
    }
    await FirebaseAuth.instance.signOut();
    (await SharedPreferences.getInstance()).clear();
    if (context.mounted) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const AuthScreen()),
        (route) => false,
      );
    }
  }

  Future<void> deleteAccount(BuildContext context) async {

    // it was only signing the user out so I wrote the real delete account code -MG
    final user = FirebaseAuth.instance.currentUser;
    signOut(context);
    if(user != null){
      await FirebaseFirestore.instance.collection('users').doc(user.uid).delete();
      await user.delete();
    }
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(AppStrings.deleteAccountMessage),
      ),
    );
    (await SharedPreferences.getInstance()).clear();
    // if (context.mounted) {
    //   Navigator.pushAndRemoveUntil(
    //     context,
    //     MaterialPageRoute(builder: (context) => const AuthScreen()),
    //         (route) => false,
    //   );
    // }
  }

  Future<void> updateUser(UserModel userModel) async {
    user = userModel;

    await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .update(userModel.toJson())
        .then((value) => log("User Updated"))
        .catchError((error) => log("Failed to update user: $error"));
    await Preferences.saveUser(user);
  }

  Future<String?> uploadProfilePicture(File imageFile) async {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    try {
      final fileName = 'upload/${user.uid}_$timestamp.jpg';
      final ref = FirebaseStorage.instance.ref().child(fileName);
      await ref.putFile(imageFile, SettableMetadata(contentType: "image/jpeg"));

      return await ref.getDownloadURL();
    } catch (e) {
      log('Upload failed: $e');
      return null;
    }
  }
}
