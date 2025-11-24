import 'package:flutter/material.dart';

class secondPage extends StatelessWidget {
  final String data;

  const secondPage({super.key,required this.data});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(appBar: AppBar(title: Text("second page"),),
      body: Center(child: Text(data , style: TextStyle(fontSize: 30),),),
      
    );
  }
}