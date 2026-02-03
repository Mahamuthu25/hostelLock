import 'package:flutter/material.dart';
class RegisterPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     body:SizedBox.expand(
        child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset('lib/assets/image/success.jpeg',height: 150,),
                      Text("Registered Successfully"),
                    ],
      ),
      ),
      
      );
    
  }
}