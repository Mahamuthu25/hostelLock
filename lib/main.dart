import 'package:flutter/material.dart';
import 'InsideLockPage.dart';
import 'AdminLogin.dart';
import 'OutsideLockPage.dart';
import 'dart:async';


void main() {
  runApp(MyApp());
}

// ---------------- MAIN APP ----------------
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}

// ---------------- SPLASH SCREEN ----------------
class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    
    Timer(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => SelectPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(
        child: Image.asset(
          'lib/assets/image/Splash.jpeg',
      
        ),
      ),
    );
  }
}

// ---------------- SELECT PAGE (SECOND PAGE) ----------------
class SelectPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     
      body: Stack(
        children: [
         
          Positioned(
            top: 0,
            left: 0,
            child: Image.asset(
              'lib/assets/image/cir.jpeg',
              width: 150,
            ),
          ),
          

          
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [

                // Inside Lock
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => InsideLockPage()),
                    );
                  },
                  child: Column(
                    children: [
                      Image.asset('lib/assets/image/insidelocki.jpeg', height: 120),
                      Text("Inside Lock"),
                    ],
                  ),
                ),

                // Outside Lock
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => OutsideLockPage()),
                    );
                  },
                  child: Column(
                    children: [
                      Image.asset('lib/assets/image/outsidelocki.jpeg', height: 120),
                      Text("Outside Lock"),
                    ],
                  ),
                ),

                
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => AdminLogin()),
                    );
                  },
                  child: Column(
                    children: [
                      Image.asset('lib/assets/image/admin.jpeg', height: 120),
                      Text("Admin Login"),
                    ],
                  ),
                ),

              ],
            ),
          ),
        ],
      ),
    );
  }
}




