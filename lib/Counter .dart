import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ronaldo extends StatefulWidget {
  const ronaldo({super.key});

  @override
  State<ronaldo> createState() => _ronaldoState();
}

class _ronaldoState extends State<ronaldo> {
  int pressing =0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CupertinoColors.systemPurple,
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: Text("zoom"),
        titleTextStyle: TextStyle(fontSize: 40),
        actions: [

          Icon(Icons.notifications,size: 40,),
          Icon(Icons.more_vert,size: 40,)
        ],



      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
           backgroundColor: Colors.blueAccent,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.black,
          selectedFontSize: 18,

          items: [


            BottomNavigationBarItem(icon: Icon(Icons.home),label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.settings),label: "setting"),
            BottomNavigationBarItem(icon: Icon(Icons.person),label: "profile"),

          ],


      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(onPressed: (){
            setState(() {
              pressing++;
            });

          },

          child: const Icon(Icons.add),

            backgroundColor: Colors.blueAccent,

          ),
          SizedBox(width: 20,),
          FloatingActionButton(onPressed: (){
            setState(() {
              pressing--;
            });

          },

          child:Icon(Icons.remove),

            backgroundColor: Colors.redAccent,

          ),
        ],
      ),

       body: Center(
         child: Text("Total pressed : $pressing",style: TextStyle(fontSize: 30),),
       ),
   
      
    );
  }
}
