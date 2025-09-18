import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class iosintro extends StatefulWidget {
  const iosintro({super.key});

  @override
  State<iosintro> createState() => _iosintroState();
}

class _iosintroState extends State<iosintro> {
  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text("noman"),
        leading: Icon(CupertinoIcons.back),

      ),

        child:Center(

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
            Text("Noman now writing a code for ios app",style: TextStyle(color: CupertinoColors.destructiveRed),)
             ,SizedBox(height: 20,)
              ,CupertinoButton.filled(child:Text("noman"), onPressed:(){} )
          ],),
        )


    );
  }
}
