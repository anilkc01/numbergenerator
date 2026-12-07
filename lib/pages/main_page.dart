import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class MainPage extends StatefulWidget {
  const new({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title:Text("Rich Text Page"),backgroundColor:Colors.lightBlueAccent, centerTitle: true),
      body: Container(
        
      )
    );
  }
}