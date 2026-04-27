import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
// import "package:portfolio_app/Counterscreen.dart";
// import "package:portfolio_app/home_screen.dart";
// import "package:portfolio_app/Counterscreen.dart";
import 'package:portfolio_app/HomeScreen.dart';

void main(){
  runApp(MyApp());

}

// Material App Wrapper

class MyApp extends StatelessWidget{
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Portfolio App",
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
      home: Homescreen(), //Default Root
    );
  }

}