import 'package:flutter/material.dart';
import 'package:flutterapp_assi1/Throw.dart';

class ThrowingApp extends StatelessWidget {
  const ThrowingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: const Color.fromARGB(255, 33, 36, 194),
        body: const Throw(),
      ),
    );
  }
}
