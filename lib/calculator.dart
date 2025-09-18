import 'package:flutter/material.dart';

class calculatio extends StatefulWidget {
  const calculatio({super.key});

  @override
  State<calculatio> createState() => _calculatioState();
}

class _calculatioState extends State<calculatio> {
  final TextEditingController _firstnumber = TextEditingController();
  final TextEditingController _secondnumber = TextEditingController();
  double _result = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        title: Text(
          "CALCULATOR",
          style: TextStyle(color: Colors.white, fontSize: 30),
        ),
        actions: [Icon(Icons.calculate, size: 60)],
      ),

      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          children: [
            TextField(
              controller: _firstnumber,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: "First number ",
                labelText: "First number",
                labelStyle: TextStyle(color: Colors.red, fontSize: 25),
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: _secondnumber,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: "Second number ",
                labelText: "Second number",
                labelStyle: TextStyle(color: Colors.red, fontSize: 25),
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                IconButton(onPressed: _sub, icon: Icon(Icons.remove)),
                IconButton(onPressed: _add, icon: Icon(Icons.add)),

                TextButton(
                  onPressed: () {
                    _multiple();
                  },
                  child: Text("*", style: TextStyle(fontSize: 30)),
                ),
                TextButton(
                  onPressed: () {
                    _division();
                  },
                  child: Text("/", style: TextStyle(fontSize: 30)),
                ),
              ],
            ),
            SizedBox(height: 20),

            Text(
              "Result : $_result",
              style: TextStyle(
                fontSize: 20,
                color: Colors.green,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _add() {
    double first = double.tryParse(_firstnumber.text) ?? 0;
    double second = double.tryParse(_secondnumber.text) ?? 0;
    _result = first + second;
    setState(() {});
  }

  void _sub() {
    double first = double.tryParse(_firstnumber.text) ?? 0;
    double second = double.tryParse(_secondnumber.text) ?? 0;
    _result = first - second;
    setState(() {});
  }

  void _multiple() {
    double first = double.tryParse(_firstnumber.text) ?? 0;
    double second = double.tryParse(_secondnumber.text) ?? 0;
    _result = first * second;
    setState(() {});
  }

  void _division() {
    double first = double.tryParse(_firstnumber.text) ?? 0;
    double second = double.tryParse(_secondnumber.text) ?? 0;
    _result = first / second;
    setState(() {});
  }
}
