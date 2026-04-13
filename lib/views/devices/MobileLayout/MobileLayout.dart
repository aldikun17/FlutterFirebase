
import 'package:firstflutterproject/appfirebase/AppFirebase.dart';
import 'package:flutter/material.dart';

class MobileLayout extends StatelessWidget{
  const MobileLayout({ Key? key}) : super (key : key);

  @override
  Widget build(BuildContext context){
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  AppFirebase firebase_init = AppFirebase();

  Map<String,String> creds;

  login_cred() async {
    
    creds = {
      'email':emailController.text,
      'password':passwordController.text
    };

    var login_result = await firebase_init.firebaseLogin(creds);

  }

 

    return Scaffold(
      appBar: AppBar(
        title: Text("Mobile Whatchuchu"),
        backgroundColor: Colors.blue,
      ),
      backgroundColor: Colors.green[300],
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(25),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.lock, size: 80, color: Colors.white),
                SizedBox(height: 20),
                Text(
                  "Welcome Back",
                  style: TextStyle(
                    fontSize: 28,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 40),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: TextField(
                    controller: emailController,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: "Email",
                      icon: Icon(Icons.email),
                    ),
                  ),
                ),

                SizedBox(height: 20),

                Container(
                  padding: EdgeInsets.symmetric(horizontal: 15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: TextField(
                    controller: passwordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: "Password",
                      icon: Icon(Icons.lock),
                    ),
                  ),
                ),

                SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.all(15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () {
                      login_cred();
                    },
                    child: Text("LOGIN"),
                  ),
                ),

                SizedBox(height: 20),

                Text(
                  "Don't have an account? Sign up",
                  style: TextStyle(color: Colors.white),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

}