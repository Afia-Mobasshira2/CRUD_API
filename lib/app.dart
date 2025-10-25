import 'package:flutter/material.dart';
import 'package:modu10_v1/home.dart';
import 'package:modu10_v1/module_11/Class2Stack.dart';
import 'package:modu10_v1/module_11/gridViewClass1.dart';
import 'package:modu10_v1/module_11/module_11_class1_List.dart';
import 'package:modu10_v1/module_16/CRUD/crud.dart';

class MyApp extends StatelessWidget {   //stateless -> unchange thake , stateful change hoi time er shathe
  //inharitance -> class myapp extands
  MyApp({super.key}); ///myapp constractor

  



  @override  //build method over ride kora
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'batch 12',
      home: Crud(),
    ); //shokol widget combine kore likhi ->  materialapp , material aktai hoi
   
   }
  }
