import 'package:flutter/material.dart';
import 'screens/new_bill_screen.dart';

void main(){
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home:NewBillScreen(),
    ),
  );
}