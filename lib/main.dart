import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:newsappui/Views/Home_Page.dart';

import 'Services/News_Service.dart';

void main() async{
  runApp(const MYApp());
}



class MYApp extends StatelessWidget {
  const MYApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(scaffoldBackgroundColor: Colors.lightBlueAccent.shade400),
      home: HomePage() ,
    );
  }
}

