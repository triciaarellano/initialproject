import 'package:flutter/material.dart';
import 'package:initialproject/statelessClasses.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Profile Card - Flutter Machine Problem',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: Scaffold(
        body: StatelessContainer(),
      ),
    ),
  );
}
