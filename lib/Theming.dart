import 'package:flutter/material.dart';

class themings extends StatefulWidget {
  const themings({super.key});

  @override
  State<themings> createState() => _themingsState();
}

class _themingsState extends State<themings> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Settings"),

      ),
      body: Center(

        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
           // crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              TextField(

                decoration: InputDecoration(
                  hintText: "name",
                  label: Text("name"),
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(),
                 enabledBorder: OutlineInputBorder(
                   borderSide: BorderSide(color: Colors.red,width: 5),
                     borderRadius: BorderRadius.circular(15)
                 ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(color: Colors.blueAccent,width: 5),

                  )
                ),

              ),
              SizedBox(height: 20,),
              TextField(
                obscureText: true,
                decoration: InputDecoration(

                  prefixIcon: Icon(Icons.password),
                    hintText: "password", 

                    border: OutlineInputBorder(),
                    enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.pinkAccent,width: 5),
                      borderRadius: BorderRadius.circular(15)
                    ),

                ),

              ),
            ],
          ),
        ),
      ),
    );
  }
}

