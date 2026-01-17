import 'package:currency_converter/currency_converter_material_page.dart';
import 'package:flutter/material.dart';

void main(){
  runApp(const MyApp());
}
//types of widgets
//1.statelesswidget  these are imutable
//2.statefulwidget these aare mutable

//state

// types of design to follow 
// 1.material design  by google
// 2.cupertino design by apple

class MyApp  extends StatelessWidget{
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: CurrencyConverterMaterialPage(),

    );
  }
}