import 'package:firstflutterproject/views/pages/userpage/pages/Products/ProductCatalog.dart';
import 'package:flutter/material.dart';
import 'package:firstflutterproject/appfirebase/AppFirebase.dart';

class DrawerContent extends StatefulWidget{

  @override
  State<DrawerContent> createState() => DrawerStateContent();

}

class DrawerStateContent extends State<DrawerContent>{

  AppFirebase firebase_init = AppFirebase();

  Map<String,Map<String,dynamic>> contentDrawer = {
    'home': {
      'icon': Icon(Icons.home),
      'label': "Home",
      'pages' : null
    },
    'product': {
      'icon': Icon(Icons.warehouse),
      'label': "Products",
      'pages' : ProductCatalog()
    },
    'sign-out': {
      'icon': Icon(Icons.settings_power),
      'label': "Sign Out",
      'pages' :null
    },
  };

  auth_destroy() async {
    
    firebase_init.authDestroy();
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.blue),
            child: Text('Drawer Header'),
          ),

          ...contentDrawer.entries.map((entry) => ListTile(
            leading: entry.value['icon'],
            title: Text(entry.value['label']),
            onTap: (){
              if(entry.value['pages'] != null){
                Navigator.push(context,
                  MaterialPageRoute(builder: (context) => entry.value['pages'] )
                );
              }
              if(entry.key == "sign-out"){
                auth_destroy();
              }
              
            },
          )).toList(), 

        ],
      ),
    );
  }

}