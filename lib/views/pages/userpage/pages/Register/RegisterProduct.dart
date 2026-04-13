import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firstflutterproject/appfirebase/AppFirebase.dart';
import 'package:firstflutterproject/views/pages/userpage/drawer/drawerContent.dart';
import 'package:flutter/material.dart';


class RegisterProduct extends StatelessWidget{
  final String collectionName;

  RegisterProduct({ required this.collectionName });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: productRegistration(tableName: collectionName),
    );
  }

}

class productRegistration extends StatefulWidget {
  final String tableName;
  productRegistration({ required this.tableName});

@override
State<productRegistration> createState() => productRegistrationContent(collectionName: tableName);

}

class productRegistrationContent extends State<productRegistration>{

  final String collectionName;
  productRegistrationContent({ required this.collectionName});

  TextEditingController productName        = TextEditingController();
  TextEditingController productDescription = TextEditingController();

  AppFirebase firebaseInit = AppFirebase();

  Future productRegistration() async {

    var inputProduct = {
      'product name' : productName.text,
      'product desc' : productDescription.text
    };

    var productRegistered = await firebaseInit.store(inputProduct, collectionName);

  }

  void dispose(){

    productName.clear();

    productDescription.dispose();

    super.dispose();
    
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(
        title: Text("Product Registration"),
        leading: Builder(
          builder: (context) {
            return IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            );
          },
        ),
      ),
      drawer: DrawerContent(),
      body: SafeArea(
        child: Form(
          child: Column(
            children: [
              Expanded(
                child: TextField(
                  controller: productName,
                  decoration: InputDecoration(
                    hint: Text("Enter Product Name"),
                    label: Text("Enter Product Name")
                  ),
                )
              ),
              Expanded(
                child: TextField(
                  controller: productDescription,
                  decoration: InputDecoration(
                    hint: Text("Enter Product Description"),
                    label: Text("Enter Product Description")
                  ),
                )
              ),

              ElevatedButton(
                onPressed: () => productRegistration(), 
                child: Text("Submit")
              )
            ],
          )
        ),
      )
    ); 
  }

}