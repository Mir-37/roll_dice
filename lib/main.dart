import 'package:flutter/material.dart';
import 'package:udemy_flutter/gradient_container.dart';

void main() {
  runApp(
    const MaterialApp(
      home: Scaffold(
        body: GradientContainer(
          gradColors: [
            Color.fromARGB(255, 42, 111, 138),
            Color.fromARGB(255, 142, 203, 231),
            Color.fromARGB(255, 4, 181, 194),
          ],
        ),
      ),
    ),
  );
}
