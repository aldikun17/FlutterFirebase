import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firstflutterproject/appfirebase/AppFirebase.dart';
import 'package:flutter/material.dart';

class getProduct extends StatelessWidget{

  final String collectionId;

  getProduct({ required this.collectionId });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:productInformation( productID: collectionId )
    );
  }
}

class productInformation extends StatefulWidget{

  final String productID;

  productInformation({ required this.productID });

  @override
  State<productInformation> createState() => productDescription( productInfo: productID );

}

class productDescription extends State<productInformation> {
  
  final String productInfo;

  productDescription({ required this.productInfo });
  AppFirebase fireInit = AppFirebase();

  TextEditingController updateProductName        = TextEditingController();
  TextEditingController updateProductDescription = TextEditingController();

  Future<void> updateProduct() async {

    var collectionName = "products";

    var updateInput = {
      'product name' : updateProductName.text,
      'product desc' : updateProductDescription.text
    };

    var updateResult = await fireInit.updateCollection(updateInput, collectionName, productInfo);

    print(updateResult);

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: SizedBox(
            width: 650,
            child: Padding(
              padding: EdgeInsetsGeometry.all(5),
              child: TextField(
                  controller: updateProductName,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.black12,
                    hintText: 'Enter New Product Name',
                    prefixIcon: Icon(Icons.email),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none, // Removes the default line
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.blue, width: 2),
                    ),
                  ),
                ),
            ),
          ),
        ),

        Center(
            child: SizedBox(
            width: 650,
            child: Padding(
              padding: EdgeInsetsGeometry.all(5),
              child: TextField(
                  controller: updateProductDescription,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.grey[200],
                    hintText: 'Enter New Product Description',
                    prefixIcon: Icon(Icons.email),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none, // Removes the default line
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.blue, width: 2),
                    ),
                  ),
                ),
            ),
          ),
        ),
        Center(
          child: ElevatedButton(
            onPressed: (){
              updateProduct();
            },
            child: Text("Update this shit")
          ),
        )
        ],
      ),
    );
  }
}