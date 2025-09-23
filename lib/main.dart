import 'package:basic/Column%20Row.dart';
import 'package:basic/ListView%20GridView%20SizedBox%20%20Container.dart';
import 'package:basic/REspomsible.dart';
import 'package:basic/Textfield%20Theming%20nevigation.dart';
import 'package:basic/Theming.dart';
import 'package:basic/calculator.dart';
import 'package:basic/container%20dialouge.dart';
import 'package:basic/imageMterialappScaffold_Icon.dart';
import 'package:basic/ios%20design.dart';
import 'package:basic/Counter .dart';
import 'package:basic/navigator.dart';
import 'package:basic/project/WaterTracker.dart';
import 'package:basic/project/WaterTracking.dart';
import 'package:basic/test.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(Myapp());
}

class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      // theme: ThemeData(
      //   brightness: Brightness.light,
      //     appBarTheme: AppBarTheme(
      //         backgroundColor: Colors.blueAccent,
      //       titleTextStyle:TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.bold,letterSpacing: 2) ,
      //
      //     ),
      //   inputDecorationTheme: InputDecorationTheme(
      //     focusedBorder: OutlineInputBorder(
      //       borderRadius: BorderRadius.circular(40),
      //       borderSide: BorderSide(color: Colors.blueAccent,width: 5)
      //     ),
      //     labelStyle:TextStyle(),
      //     hintStyle: TextStyle(color: Colors.greenAccent),
      //   )
      // ),
      // darkTheme: ThemeData(
      //     brightness: Brightness.dark,
      //     appBarTheme: AppBarTheme(
      //       backgroundColor: Colors.greenAccent,
      //       titleTextStyle:TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.bold,letterSpacing: 2) ,
      //
      //     ),
      //     inputDecorationTheme: InputDecorationTheme(
      //       focusedBorder: OutlineInputBorder(
      //           borderRadius: BorderRadius.circular(40),
      //           borderSide: BorderSide(color: Colors.blueAccent,width: 5)
      //       ),
      //       labelStyle:TextStyle(),
      //       hintStyle: TextStyle(color: Colors.greenAccent),
      //     )
      // ),
      // themeMode: ThemeMode.system,

      home: const navigatorclass(),
    );
  }
}
