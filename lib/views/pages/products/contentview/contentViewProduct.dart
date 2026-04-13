import 'package:flutter/material.dart';

class contentViewProduct extends StatefulWidget{
  @override
  State<contentViewProduct> createState() => contentViewProductContent();

}

class contentViewProductContent extends State<contentViewProduct> {

  @override
  Widget build(BuildContext context){
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: EdgeInsets.all(5),
            child: Text('content1'),
          ),
        ),

        Expanded(
          child: Container(
            padding: EdgeInsets.all(5),
            child: Text('content 2'),
          ),
        ),
      ],
    );
  }

}