import 'package:flutter/material.dart';
import 'package:sample/presentation/dynamic_form_page.dart';
import 'package:sample/presentation/trip_register_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Trip Registration',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.grey[50],
      ),
      home: const DynamicFormPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}


//Type of busiiness

//1. sALARIED
//2. BUSSINESS

//1. Other income pay
//2. total net salary
//3. total net salary
//4, deduction in salary
//5. total liabilty
//6. expenditure
//7.Total deduction

//NET PROFIT
//NET  LOSSESS
// TOTAL PROFIT FROM THE COMPANY
//TOTAL ASSETS IMCOME