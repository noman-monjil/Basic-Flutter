import 'package:flutter/material.dart';

class textfieldtheming extends StatefulWidget {
  const textfieldtheming({super.key});

  @override
  State<textfieldtheming> createState() => _textfieldthemingState();
}

class _textfieldthemingState extends State<textfieldtheming> {
  TextEditingController _emailTEC = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.blue),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(15),
          child: Column(
            children: [
              TextField(
                controller: _emailTEC,
                maxLines: 5,
                maxLength: 30,
                onTap: (){print("Tap on description");},
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.red, width: 100),
                    borderRadius: BorderRadius.circular(30),

                  ),
                  label: Text("email"),
                  icon: Icon(Icons.add),

                  hintText: "Descript",
                 // prefixIcon: Icon(Icons.email),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blueAccent, width: 3),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(width: 2),
                  ),
                ),

              ),
              SizedBox(height: 30),
              TextField(
                obscureText: true,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.red),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  hintText: "password",
                  prefixIcon: Icon(Icons.password),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.red,width: 4),
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
              SizedBox(height: 30),
              ElevatedButton(onPressed: (){
                //_emailTEC.clear();
                _emailTEC.text="clear";
              }, child: Text("Clear email"))
            ],
          ),
        ),
      ),
    );
  }
}
