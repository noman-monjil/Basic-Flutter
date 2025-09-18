import 'package:flutter/material.dart';

class waterOfglss extends StatefulWidget {
  const waterOfglss({super.key});

  @override
  State<waterOfglss> createState() => _waterOfglssState();
}

class _waterOfglssState extends State<waterOfglss> {
  final TextEditingController _glassTEC = TextEditingController(text: '1');

  List<_WaterTrack> waterlist = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFD9AAF7),
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,

        title: Row(
          children: [
            SizedBox(width: 18),
            Text(
              'Water Trcker',
              style: TextStyle(
                fontSize: 33,
                fontWeight: FontWeight.bold,
                color: Colors.white70,
              ),
            ),
            SizedBox(width: 18),
            Icon(Icons.water_drop, color: Colors.white),
          ],
        ),
      ),
      body: Column(
        children: [
          Text(
            'You have drunk',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 26),
          ),
          Text(
            sumofglass().toString(),
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 26),
          ),
          Text("Glasses",  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 26),),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: 50,
                child: TextField(
                  controller: _glassTEC,
                  keyboardType: TextInputType.number,
                  textAlign: TextAlign.center,
                ),
              ),
              TextButton(
                onPressed: _addwaterglass,
                style: TextButton.styleFrom(backgroundColor: Colors.black),
                child: Text(
                  "Add",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          Expanded(
            child: ListView.separated(
              itemCount: waterlist.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(
                    "${DateTime.now().hour}:${DateTime.now().minute}",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 19),
                  ),
                  subtitle: Text(
                    "${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}",
                  ),
                  leading: CircleAvatar(child: Text("${index + 1}")),
                  trailing: IconButton(
                    onPressed: () {
                      _deltewaterlist(index);
                    },
                    icon: Icon(Icons.delete),
                  ),
                  iconColor: Colors.white,
                   tileColor: Colors.purpleAccent,

                );
              },
              separatorBuilder: (context, index) {
                return Divider();
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.blueAccent,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'setting'),
        ],
        selectedItemColor: Colors.white,
        selectedLabelStyle: TextStyle(fontSize: 14),
        selectedIconTheme: IconThemeData(size: 40),
        unselectedLabelStyle: TextStyle(fontSize: 14),
        unselectedIconTheme: IconThemeData(size: 30),
      ),
    );
  }

  void _addwaterglass() {
    if (_glassTEC == 0) {
      _glassTEC.text = '1';
    }
    final int NumberOfglass = int.tryParse(_glassTEC.text) ?? 1;
    _WaterTrack watertrack = _WaterTrack(
      noofglass: NumberOfglass,
      dateTime: DateTime.now(),
    );
    waterlist.add(watertrack);

    setState(() {});
  }

  int sumofglass() {
    int count = 0;

    for (_WaterTrack t in waterlist) {
      count += t.noofglass;
    }
    return count;
  }

  int _deltewaterlist(int index) {
    int count = 0;
    for (_WaterTrack t in waterlist) {
      count -= t.noofglass;
    }

    waterlist.removeAt(index);
    setState(() {});
    return count;
  }
}

class _WaterTrack {
  final int noofglass;
  DateTime dateTime;

  _WaterTrack({required this.noofglass, required this.dateTime});
}
