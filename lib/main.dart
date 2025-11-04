import 'package:flutter/material.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});
  
  @override
  Widget build(BuildContext context) {
   
    return const MaterialApp(
      home: Scaffold
      (body:Center
      (child:Column(
      )
      ),
      backgroundColor: Color.fromARGB(244, 33, 5, 109,
      ),
    
    ),
    ) ;
    
  }
}

