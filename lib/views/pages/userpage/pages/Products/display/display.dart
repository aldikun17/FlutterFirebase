import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firstflutterproject/views/pages/userpage/pages/Products/get/getProduct.dart';
import 'package:flutter/material.dart';

class displayProducts extends StatelessWidget{

  final String productId;

  displayProducts({ required this.productId });

  @override
  Widget build(BuildContext context) {

    CollectionReference products = FirebaseFirestore.instance.collection('products');

    return FutureBuilder<DocumentSnapshot>(
      future: products.doc(productId).get(),
      builder: ((context , snapshot){
        if(snapshot.connectionState == ConnectionState.done){
          Map<String, dynamic> data = snapshot.data!.data() as Map<String, dynamic>;
          return TextButton(
            onPressed: (){
              Navigator.push(context,
                MaterialPageRoute(builder: (context) => getProduct(collectionId: productId))
              );
            },
            child: Text("${data['product name']}")
          );
        }
        return Text("Data loading...");
      }),
    );
  }

}