import 'package:flutter/material.dart';

class Countersceen extends StatefulWidget {
  const Countersceen({super.key});

  @override
  State<Countersceen> createState() => _CountersceenState();
}
class _CountersceenState extends State<Countersceen> {
  int counter = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Center(
            child: Stack(
              alignment: Alignment.center,
              clipBehavior: Clip.none,
              children: [Container(
                height: MediaQuery.sizeOf(context).height*0.20,
                width: MediaQuery.sizeOf(context).width*0.95,
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [
                    Colors.blue, Colors.green
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight),
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
                Positioned(
                  top: 120,
                    child: CircleAvatar(
                  radius: 50,
                      child: CircleAvatar(
                        radius: 45,
                        child: ClipOval(
                            child: Image.network("https://as2.ftcdn.net/v2/jpg/03/83/25/83/1000_F_383258331_D8imaEMl8Q3lf7EKU2Pi78Cn0R7KkW9o.jpg",
                                height: 100,
                                width: 100,
                                fit: BoxFit.cover),
                        ),
                      ),
                    ),),
            ]),
          ),
          SizedBox(height: 48),
          Text("Counter", style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),),
          SizedBox(height: 8,),
          Text("you may proceed this many times", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
          SizedBox(height: 8,),
          Text(
            counter >= 6 ? "Wow!" : counter.toString(),
            style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),),
          SizedBox(height: 8,),

          ElevatedButton(onPressed: () {
            print("Adding....");
            setState(() {
                counter ++;
            });
            print("Count Values: $counter");
          },
            style: ElevatedButton.styleFrom(
              minimumSize: Size(300, 40),
              backgroundColor: Colors.red,
            ),
            child: Text("Add",
            style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold, color: Colors.black),),

          ),
        ],
      ),
    );
  }
}
