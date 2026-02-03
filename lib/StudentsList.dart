import 'package:flutter/material.dart';
import 'package:hostellock/InsideList.dart';
import 'package:hostellock/OutsideList.dart';
class Studentslist extends StatefulWidget {
  @override
  State<Studentslist> createState() => _StudentslistState();
}

class _StudentslistState extends State<Studentslist> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
     body:Stack(
      children: [
        Positioned(
          top: 0,
          left: 0,
          
          child: Image.asset('lib/assets/image/cir.jpeg')
        ),
        Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
            SizedBox(
                  width: 200,
                  height: 50,
                  child: MaterialButton(
                     color: Colors.lightBlueAccent,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    onPressed: () {
                    
                      Navigator.push(
                       context , MaterialPageRoute(builder: (context)=>Insidelist()));
                    },
                  
                    child: Text("Inside Lock List", style: TextStyle(color: Colors.white, fontSize: 18)),
                  ),
                 
                ),
                 SizedBox(height: 20),
                 
                 SizedBox(
                  width: 200,
                  height: 50,
                  child: MaterialButton(
                     color: Colors.lightBlueAccent,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    onPressed: () {
                    
                      Navigator.push(
                       context , MaterialPageRoute(builder: (context)=>Outsidelist()));
                    },
                  
                    child: Text("Outside Lock List", style: TextStyle(color: Colors.white, fontSize: 18)),
                  ),
                  
                ),
            ],
          ),
        )
        
      ],
     ) ,
    );
  }
}