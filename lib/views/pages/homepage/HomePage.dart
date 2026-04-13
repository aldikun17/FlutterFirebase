import 'package:firstflutterproject/views/layout/ResponsiveLayout.dart';
import 'package:firstflutterproject/views/devices/MobileLayout/MobileLayout.dart';
import 'package:firstflutterproject/views/devices/DesktopLayout/DesktopLayout.dart';
import 'package:firstflutterproject/views/devices/TabletLayout/TabletLayout.dart';
import 'package:flutter/material.dart';
import 'package:firstflutterproject/api/ApiInit.dart';

void main() => runApp(Homepage());

class Homepage extends StatefulWidget{
  
  @override
  State<Homepage> createState() => homePageContent();
  
}

class homePageContent extends State<Homepage> {

  @override
  void initState(){
    super.initState();
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: ResponsiveLayout( mobileDimensions: MobileLayout(), desktopDimensions: DeskopLayout() , tabletDimensions: TabletLayout() )
    );
  }

}