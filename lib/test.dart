import 'package:flutter/material.dart';

class Testcase extends StatefulWidget {
  const Testcase({super.key});

  @override
  State<Testcase> createState() => _TestcaseState();
}

class _TestcaseState extends State<Testcase> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text(
          "ZOOM",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
      ),
      
    );
  }
}
