import 'package:flutter/material.dart';
import 'package:initialproject/statelessClasses.dart';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        backgroundColor: const Color.fromARGB(255, 255, 217, 81),
        body: StatelessGradient(),
      ),
    ),
  );
}
