import 'package:flutter/material.dart';
class Insidelist extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
      body: Stack(
        children: [
          // 1. Left Top Corner Image
          Positioned(
            top: 0,
            left: 0,
            child: Image.asset('lib/assets/image/cir.jpeg', width: 150),
          ),
          Positioned(
            top: 15,
            right: 45,
         child:  Text("Inside Lock List", style: TextStyle(color: Colors.black, fontSize: 18)),
          ),
          Positioned(
            top: 40,
            right: 40,
            child: MaterialButton(
                     color: Colors.lightBlueAccent,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    onPressed: () {
                  
                    },
                     child:  Text("Inside Lock List", style: TextStyle(color: Colors.white, fontSize: 18)),
                      
                    ) ,  
          ),
         Center(child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          
          children: [
            Positioned(
            top: 0,
            left: 20,
            right: 20,
            bottom: 150,
            child: Image.asset('lib/assets/image/rect.jpeg'),
          ),
          Positioned(
            top: 0,
            left: 20,
            right: 20,
            bottom: 300,
            child: Image.asset('lib/assets/image/rect.jpeg'),
          ),
          Positioned(
            top: 5,
            left: 20,
            right: 20,
            bottom: 450,
            child: Image.asset('lib/assets/image/rect.jpeg'),
          ),
          Positioned(
            top: 10,
            left: 20,
            right: 20,
            bottom: 600,
            child: Image.asset('lib/assets/image/rect.jpeg'),
          ),
          Positioned(
            top: 15,
            left: 20,
            right: 20,
            bottom: 750,
            child: Image.asset('lib/assets/image/rect.jpeg'),
          ),
         ],)
          
         ),
         
         
        ],
       
      ),
      
    );
  }
 
}
