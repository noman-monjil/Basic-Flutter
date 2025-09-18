import 'package:flutter/material.dart';

class listview_fridview_sizeview extends StatefulWidget {
  const listview_fridview_sizeview({super.key});

  @override
  State<listview_fridview_sizeview> createState() => _listview_fridview_sizeviewState();

}

class _listview_fridview_sizeviewState extends State<listview_fridview_sizeview> {

  List<String>FriendList=["Noman","Delowar","Rahul","Firoz","Jubyer"];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
      body: ListView.builder(
        itemCount: FriendList.length,
        //scrollDirection: Axis.horizontal,
        itemBuilder: (context,index){
          return Column(
            children: [
              SizedBox(
                height: 10,
              ),
              Text(FriendList[index])
            ],
          );

        },
      ),
    );
  }
}
