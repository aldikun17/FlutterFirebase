import 'package:firstflutterproject/views/pages/web/registration/RegistrationPage.dart';
import 'package:flutter/material.dart';
import 'package:firstflutterproject/appfirebase/AppFirebase.dart';

class DeskopLayout extends StatefulWidget{

  @override
  State<DeskopLayout> createState() => deskopLayoutContent();
}

class deskopLayoutContent extends State<DeskopLayout>{

  var messageNotif = "";

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  AppFirebase firebaseInit = AppFirebase();

  var firebaseResult;

  loginCredentials() async {

    Map<String, String> userCredentials = {
      "email"     : emailController.text,
      "password"  : passwordController.text
    };
    
    var loginResult = await firebaseInit.firebaseLogin( userCredentials );

    setState((){
      firebaseResult = loginResult;
    });

    if(firebaseResult == "400"){
      setState((){ messageNotif = "Mismatch Credentials"; });
      _showDelayedSnackBar(context,messageNotif);
    }

  }

  _showDelayedSnackBar(BuildContext context ,messageNotif ) {
    // Delay the execution of the snackbar by 2 seconds
    Future.delayed(Duration(seconds: 1), () {
      // Ensure the context is still valid before showing the SnackBar
      if (context.mounted) {
        final snackBar = SnackBar(
          content: Text(messageNotif),
          duration: Duration(seconds: 2), // The snackbar itself will be visible for 2 seconds
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () {
              // Some action
            },
          ),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: Colors.deepPurple[300],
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
                      loginCredentials();
                    },
                    child: Text("LOGIN"),
                  ),
                ),

                SizedBox(height: 20),

                TextButton(
                  onPressed: (){
                    Navigator.push( context ,
                      MaterialPageRoute(builder: (context) => RegistrationPage())
                    );
                  },
                  child: Text("Don't have a account? Sign up")
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

}