import 'package:firebase_auth/firebase_auth.dart';
import 'package:firstflutterproject/views/pages/homepage/HomePage.dart';
import 'package:firstflutterproject/views/pages/userpage/UserPage.dart';
import 'package:flutter/material.dart';

class MainPage extends StatelessWidget {
  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, loginStatus){
          if(loginStatus.hasData){
            return userPage();
          } else {
            return Homepage();
          }
        },
      ),
    );
  }
}