import 'package:flutter/material.dart';
import 'package:firstflutterproject/appfirebase/AppFirebase.dart';
import 'package:firstflutterproject/views/pages/userpage/UserPage.dart';

void main() => runApp(RegistrationPage());

class RegistrationPage extends StatelessWidget{

  @override
  Widget build(BuildContext context){
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: StateRegistrationPage(),
    );
  }

}

class StateRegistrationPage extends StatefulWidget{

  @override
  State<StateRegistrationPage> createState() => RegistrationPageContent();

}

class RegistrationPageContent extends State<StateRegistrationPage>{

  var myNotification;

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  AppFirebase firebaseInit = AppFirebase();

  userRegistration() async {

    var registrationInput = {
      "email" : emailController.text,
      "password" : passwordController.text
    };
    
    var registerResult = await firebaseInit.appRegister(registrationInput);
    setState(() { myNotification = registerResult; });
    if(myNotification == true){
      Navigator.push(context,
        MaterialPageRoute(builder: (context) => userPage())
      );
    } else {
      setState(() {
        myNotification = registerResult;
      });
      _showDelayedSnackBar(context,myNotification);
    }

  }

  _showDelayedSnackBar(BuildContext context, myNotification){
    Future.delayed(Duration(seconds: 1), () {
      if (context.mounted) {
        final snackBar = SnackBar(
          content: Text(myNotification),
          duration: Duration(seconds: 3), 
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () {
              
            },
          ),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }

    });

  }

  void dispose(){
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: Colors.green[300],
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(25),
          child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                Expanded(
                  child: Container(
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
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: TextField(
                      controller: passwordController,
                      decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: "Password",
                      icon: Icon(Icons.lock),
                    ),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: (){
                userRegistration();
              },
              child: Text("REGISTER")
            ),
          ],
        ),
        ),
      ),
    );
  }

}