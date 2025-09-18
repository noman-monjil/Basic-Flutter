import 'package:flutter/material.dart';

class Responsible extends StatefulWidget {
  const Responsible({super.key});

  @override
  State<Responsible> createState() => _ResponsibleState();
}

class _ResponsibleState extends State<Responsible> {
  @override
  Widget build(BuildContext context) {
    MediaQueryData mediaQueryData=MediaQuery.of(context);
    print(mediaQueryData.size.width);
    print(mediaQueryData.size.height);
    return Scaffold(
      appBar: AppBar(
        title:Text("Zoom"),
        backgroundColor: Colors.blueAccent,
      ),
      body: OrientationBuilder(
        builder: (context,Orientation orientation) {
          return Column(
            children: [
              Wrap(
                spacing: 20,
                  children: [
                    Text("sdafjhhj"),
                    Text("pppppppppppppppppppppppp"),
                    Text("eeeeeeeeeeeeeeeeeeeee"),
                    Text("llllllllllllllllllllll"),
                    Text("ttttttttttttttttttttttttt"),
                  ],
                ),
              Text(orientation.name),

            ],
          );
        }
      ),
    );
  }
}
