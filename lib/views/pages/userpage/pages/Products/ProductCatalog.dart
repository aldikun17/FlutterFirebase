import 'package:firebase_auth/firebase_auth.dart';
import 'package:firstflutterproject/views/pages/userpage/pages/Products/display/display.dart';
import 'package:firstflutterproject/views/pages/userpage/pages/Register/RegisterProduct.dart';
import 'package:flutter/material.dart';
import 'package:firstflutterproject/appfirebase/AppFirebase.dart';
import 'package:firstflutterproject/views/pages/userpage/drawer/drawerContent.dart';

void main() => runApp(ProductCatalog());

class ProductCatalog extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProductState(),
    );
  }
}

class ProductState extends StatefulWidget{

  @override
  State<ProductState> createState() => ProductContent();

}

class ProductContent extends State<ProductState> {

  final user = FirebaseAuth.instance.currentUser;

  String tableName = "products";
  
  List<String> productList = [];

  AppFirebase firebaseInit = AppFirebase();

  Future showContent( tableName , productList ) async {

    var productCatalog = await firebaseInit.showContent(tableName , productList);

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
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
        child: Column(
          children: [
            Expanded(
              child: FutureBuilder(
                future: showContent(tableName , productList),
                builder: (context, snapshot){
                  return ListView.builder(
                    itemCount: productList.length,
                    itemBuilder: (context , index){
                      return ListTile(
                        title: displayProducts( productId: productList[index] ),
                      );
                  });
                }),
            ),
            Expanded(
              child: Container(
                child: Align(
                  alignment: Alignment.centerRight,
                  child: FloatingActionButton(
                    onPressed: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context) => RegisterProduct(collectionName: "products") )
                      );
                    },
                    child: Icon(Icons.add),
                  )
                )
                ,
              ),
            ),
          ],
        ),
      ),
    );
  }

}