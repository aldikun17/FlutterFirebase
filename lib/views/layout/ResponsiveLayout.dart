import 'package:firstflutterproject/views/layout/deviceDimensions.dart';
import 'package:flutter/material.dart';

class ResponsiveLayout extends StatelessWidget{

  final Widget mobileDimensions;
  final Widget desktopDimensions;
  final Widget tabletDimensions;

  ResponsiveLayout({ required this.mobileDimensions , required this.desktopDimensions , required this.tabletDimensions });

  @override
  Widget build(BuildContext context){
    return LayoutBuilder(
      builder: (context , constraints){
        if(constraints.maxWidth < mobileWidth){
          return mobileDimensions;
        } else if(constraints.maxWidth < tabletWidth) {
          return tabletDimensions;
        } else {
          return desktopDimensions;
        }
      }
    );
  }

}