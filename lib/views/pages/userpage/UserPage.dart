import 'package:firstflutterproject/appfirebase/AppFirebase.dart';
import 'package:firstflutterproject/views/pages/products/topview/topViewProduct.dart';
import 'package:firstflutterproject/views/pages/products/contentview/contentViewProduct.dart';
import 'package:firstflutterproject/views/pages/userpage/drawer/drawerContent.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class userPage extends StatelessWidget{
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: userPageHead(),
    );
  }
}

List<String> civilStatusOption = ["single","married","seperated","widow"];

class userPageHead extends StatefulWidget{
  State<userPageHead> createState() => UserPageContent();
}

class UserPageContent extends State<userPageHead>{

  var civilStatus = '';

  var civilStatusDropdown = civilStatusOption.first;

  @override
  void initState(){
    super.initState();
  }

  @override
  Widget build(BuildContext context){
    final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
    return Scaffold(appBar: AppBar(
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
      key: scaffoldKey,
      drawer: DrawerContent(),
      body:SafeArea(
        child:SingleChildScrollView(
          child: Column(
            children:[
              //topViewProduct(),
              //contentViewProduct(),
              //DropdownButton<String>(
              //  value: civilStatusDropdown,
              //  onChanged: (String? value){
              //    setState((){
              //      civilStatusDropdown = value!;
              //    });
              //  },
              //  items: civilStatusOption.map<DropdownMenuItem<String>>((String value){
              //    return DropdownMenuItem<String>(value: value,child: Text("${value}"),);
              //  }).toList(),
              //),
            ],
          ),
        )
      ),
    );
  }
}