

import 'package:flutter/material.dart';

  //1. create a variable to store  the converted currency value
  //2. create a  function tht multiplies  the value given by the textfield ie 82
  //3. store the value in the variable we created
  //4.dispaly thet variable
class CurrencyConverterMaterialPage extends StatefulWidget{
   const CurrencyConverterMaterialPage({super.key});
  
    
  @override
  State<CurrencyConverterMaterialPage> createState() => 
     _CurrencyConverterMaterialPageState();

}
class _CurrencyConverterMaterialPageState 
    extends State<CurrencyConverterMaterialPage>{
      double result = 0;
      final TextEditingController textEditingController = TextEditingController();


  @override
    Widget build(BuildContext context){
    final border=OutlineInputBorder(
                    borderSide: BorderSide( 
                      color: Colors.red,
                      width: 2.0,
                    ),
                    borderRadius: BorderRadius.all(
                      Radius.circular(5.0)
                      ),
    );
     return Scaffold(
      backgroundColor: Colors.blueGrey, 

      appBar: AppBar(
        title: const Text('Currency Converter'),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment:MainAxisAlignment.center ,
          children: [
          Text(
              result.toString(),
              style:const TextStyle(
                fontSize: 45,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 255, 255, 255),
                ) ,
              ),
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: TextField(
                  controller: textEditingController,
                  style: const TextStyle(
                    color: Colors.black,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Please Enter The Amount In USD',
                    hintStyle: const TextStyle(
                      color: Colors.black,
                    
                    ),
                    prefixIcon: const Icon(Icons.monetization_on_outlined),
                    prefixIconColor: Colors.black,
                    filled: true,
                    fillColor: Colors.white,
                    enabledBorder: border,
                    focusedBorder: border
                    
                  ),
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                ),
              ),
              //button
              //raised button
              //text button
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextButton(
                  onPressed: (){ 
                    setState(() {
                     result = double.parse(textEditingController.text) * 82;

                    });
                  },
                  
                  style:TextButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: (Colors.white),
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5.0),
                      ),
                    ),
                    child: const Text('Convert'),
                  ) ,  
                
                ),
              


          ],
        ),
      ),
     );
   }
}
  
   




  
   

