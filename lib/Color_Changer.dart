import 'dart:math';

import 'package:flutter/material.dart';

class ColorChanger extends StatefulWidget{
  const ColorChanger({super.key});
  
  @override
  State<ColorChanger> createState() => _ColorChangerState();
  
  
}
class _ColorChangerState extends State<ColorChanger>{
  int R = Random().nextInt(256);
  int G = Random().nextInt(256);
  int B = Random().nextInt(256);
  int num= Random().nextInt(4);
  Alignment begin= Alignment.topRight ;
  Alignment end= Alignment.bottomLeft ;
  

void ColorChanger(){
  setState(() {
    int R = Random().nextInt(256);
    int G = Random().nextInt(256);
    int B = Random().nextInt(256);

  });
}

void AlignmentChanger(){
  setState(() {
    int num= Random().nextInt(4);
switch(num){
    case 0: 
    begin=Alignment.topLeft;
    end=Alignment.bottomRight;
    break;
    case 1:
    begin=Alignment.topCenter;
    end=Alignment.bottomCenter;
    break;
    case 2:
    begin=Alignment.topRight;
    end=Alignment.bottomLeft;
    break;
    case 3:
    begin=Alignment.centerLeft;
    end=Alignment.centerRight;
    default:
      }
  });
}

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
         decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(255, R, G, B),
                Color.fromARGB(90, R, G, B),
                Color.fromARGB(255, R, G, B),
            ], 
            begin: end,
            end: end,
            ),
            ),
         child:
              Column(
            children:[
              OutlinedButton(onPressed: ColorChanger,
              style: OutlinedButton.styleFrom(padding: EdgeInsets.only(bottom: 10)),
              child: Text('change color',style:TextStyle(color: Colors.white, fontSize: 30))),
              
              OutlinedButton(onPressed: AlignmentChanger,
              style: OutlinedButton.styleFrom(padding: EdgeInsets.only(bottom: 10)),
              child: Text('change direction',style:TextStyle(color: Colors.white, fontSize: 30))),
            ]
            ),
           ),
           );
  }

}