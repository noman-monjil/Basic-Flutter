import 'package:flutter/material.dart';

class navigatorclass extends StatefulWidget {
  const navigatorclass({super.key});

  @override
  State<navigatorclass> createState() => _navigatorclassState();
}

class _navigatorclassState extends State<navigatorclass> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("zoom"),
      ),
      body: Center(

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context){
                return settingclass();
              }));
            }, child: Text("Go to setting")),
            ElevatedButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context){
                return profilescreen();
              }));
            }, child: Text("Go to profile")),
          ],
        ),
      ),
    );
  }
}
class settingclass extends StatefulWidget {
  const settingclass({super.key});

  @override
  State<settingclass> createState() => _settingclassState();
}

class _settingclassState extends State<settingclass> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Setting'),
      ),
      
    );
  }
}
class profilescreen extends StatefulWidget {
  const profilescreen({super.key});

  @override
  State<profilescreen> createState() => _profilescreenState();
}

class _profilescreenState extends State<profilescreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('profile button'),
      ),
      body:Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
          ElevatedButton(onPressed: (){
            Navigator.pop(context);
          }, child: Text("Back"))

          ],
        ),
      ),

    );
  }
}


