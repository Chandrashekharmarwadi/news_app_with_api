import 'package:flutter/material.dart';
import 'package:news_app_api/Screens/HomeScreen.dart';

void main(){
  runApp(MyNewsAppDemo());
}

class MyNewsAppDemo extends StatelessWidget {
  const MyNewsAppDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyNewsApp(),
    );
  }
}
