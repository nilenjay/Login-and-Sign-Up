import 'package:bdcoetask1/Login.dart';
import 'package:bdcoetask1/signup.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    initialRoute: 'signup',
    debugShowCheckedModeBanner: false,
    routes: {
      'signup': (context)=>Login()
    },
  ));
}


