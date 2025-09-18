import 'package:flutter/material.dart';

class containerdialouge extends StatefulWidget {
  const containerdialouge({super.key});

  @override
  State<containerdialouge> createState() => _containerdialougeState();
}

class _containerdialougeState extends State<containerdialouge> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.blue),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Container(
              child: Column(
                children: [
                  Text("noman"),
                  // Text("noman"),
                  // Text("noman"),o
                  Opacity(opacity: 0.8),
                ],
              ),

              height: 100,
              width: 100,
              // color: Colors.red,
              padding: EdgeInsets.all(8),
              margin: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(20),
                image: DecorationImage(
                  image: AssetImage("assets/Image/friend.jpg"),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          Center(child: Container(height: 100, width: 100, color: Colors.red)),
          SizedBox(height: 30),
          ElevatedButton(
            style: ButtonStyle(backgroundColor:MaterialStateProperty.all(Colors.cyan)),
              onPressed: () {
            showDialog(context: context,
                barrierDismissible: false,

                builder: (context)
            {
              return AlertDialog(
                title: Text("noman"),
                content:Text("noman\ndfsa") ,

                actions: [

                  IconButton(onPressed: (){Navigator.pop(context);}, icon: Icon(Icons.cancel))
                ],
                
              );
            }

            );
          },
              child: Text("click here")),
          ElevatedButton(onPressed: (){
            showModalBottomSheet(
              barrierColor: Colors.white60,
                isDismissible: true,
                shape:RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)) ,

                context: context, builder: (context){
              return SizedBox(
                height: 500,
                width: double.infinity,
                child: Padding(

                  padding: const EdgeInsets.all(30),
                  child: Column(

                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Zoom App"),
                      Divider(height: 20,thickness: 10,color: Colors.blue,),
                      Text("Noman vai eaewaw"),
                      Text("Who wre you not goaioh")
                    ],
                  ),
                ),
              );

            });
          }, child: Text("Buttom sheet"))
          
          
        ],
      ),
    );
  }
}
