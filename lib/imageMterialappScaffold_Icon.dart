import 'package:flutter/material.dart';

class nothing extends StatefulWidget {
  const nothing({super.key});

  @override
  State<nothing> createState() => _nothingState();
}

class _nothingState extends State<nothing> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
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
      body: Center(
        // child: Icon(Icons.android,size: 50,color: Colors.blue,),
        // child: GestureDetector(
        //   onTap: (){ print("Single tap");
        //   },
        //   onDoubleTap: (){print("Double tap");},
        //   child: Image.asset(
        //     "assets/Image/friend.jpg",
        //     height: 300,
        //     width: 400,
        //     fit: BoxFit.cover,
        //   ),
        // ),
        //child: ElevatedButton(onPressed:  (){print("press fdg");}, child: Text("Notification")),
        //child: TextButton(onPressed: (){}, child: Text("afd")),
        //child: IconButton(onPressed: (){}, icon: Icon(Icons.add)),
        child: Column(
          children: [
            Text("iofadsohfa;ofi hmasudmhfucamfuheauhmmertwamuchaertwu"),
            Text("iofadsohfa;ofi hmasudmhfucamfuheauhmmertwamuchaertwu"),
            Text("iofadsohfa;ofi hmasudmhfucamfuheauhmmertwamuchaertwu"),
            Text("iofadsohfa;ofi hmasudmhfucamfuheauhmmertwamuchaertwu"),
          ],
        ),

      ),
    );
  }
}
