import 'package:demopcps/chatApp/converstion.dart';
import 'package:demopcps/newsapp/gridviewdashboard.dart';
import 'package:demopcps/webview/WebView.dart';
import 'package:flutter/material.dart';

import 'demo/demo.dart';
import 'mapspage/mapspage.dart';
import 'newsapp/dashboard.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PCPS DEMO',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home:gridviewdashboard() ,
    );
  }
}