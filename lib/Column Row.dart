import 'package:flutter/material.dart';

class Columnandrow extends StatefulWidget {
  const Columnandrow({super.key});

  @override
  State<Columnandrow> createState() => _ColumnandrowState();
}

class _ColumnandrowState extends State<Columnandrow> {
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
      
body: SingleChildScrollView(
  scrollDirection: Axis.horizontal,
  
  child: Row(
    children: [
      Column(
        children: [
          Text("Column 1"),
          Text("Column 1"),
          Text("Column 1"),
        ],
      ), Column(
        children: [
          Text("Column 2"),
          Text("Column 2"),
          Text("Column 2"),
        ],
      ), Column(
        children: [
          Row(
            children: [
              Text("from row"),
              Text("from row"),
              Text("from row"),
              Text("from row"),
              Text("from row"),
              Text("from row"),
            ],
          ),
          Text("Column 3"),
          Text("Column 3"),
          Text("Column 3"),
        ],
      ),
    ],
  ),
)

    );
  }
}
