import 'package:flutter/material.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //AppBar




        appBar: AppBar(
          title: Text("Basic Widgets", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),),
          backgroundColor: Colors.green,
          leading: Icon(Icons.home, color: Colors.white,),
          elevation: 5.0,
          actions: [
            IconButton(
                onPressed: () {
                  print("Button pressed");
                },
                icon: Icon(
                  Icons.search,
                  color: Colors.white,
                )),
          ],
        ),




        // Body
        body: Container(
          padding: EdgeInsets.only(left: 20), // top bottom left right
          height: MediaQuery.sizeOf(context).height,
          width: MediaQuery.sizeOf(context).width,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                  height: 100,
                  width: 100,
                  color: Colors.purple
              ),
              Container(
                height: 100,
                width: 100,
                color: Colors.red,
                child: Text("Majid"),
              )
            ],
          ),
        )






    );
  }
}
