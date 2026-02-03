import 'package:flutter/material.dart';
import 'StudentsList.dart';


class AdminLogin extends StatefulWidget {
  @override
  State<AdminLogin> createState() => _AdminLoginState();
}

class _AdminLoginState extends State<AdminLogin> {
  final TextEditingController userid= TextEditingController();
  final TextEditingController password=TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            child:Image.asset('lib/assets/image/cir.jpeg') ,
          ),
          Center(
            child: Image.asset('lib/assets/image/adminlogin.jpeg'),
          ),
          Padding(
            padding:EdgeInsets.symmetric(horizontal: 50),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [

                 SizedBox(height: 10,),

                customTextField('Enter user ID',userid),

                customTextField('Enter Password',password),

                SizedBox(height: 10,),

                SizedBox(
                  width: 200,
                  height: 50,
                  child: MaterialButton(
                     color: Colors.lightBlueAccent,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    onPressed: () {
                    
                      Navigator.push(
                       context , MaterialPageRoute(builder: (context)=>Studentslist()));
                    },
                  
                    child: Text("Start", style: TextStyle(color: Colors.white, fontSize: 18)),
                  ),
                ),
              ],
            ), 
          ),
         
        ],
        
      ),
    );
  }
  // Common UI for all TextFields
  Widget customTextField(String hint, TextEditingController? controller, {bool isReadOnly = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white54,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(color: Colors.black12, blurRadius: 5, offset: Offset(0, 3)),
          ],
        ),
        child: TextFormField(
          controller: controller,
          readOnly: isReadOnly,
          validator: (value) {
            if(!isReadOnly && (value==null||value.trim().isEmpty)){
              print('Please Enter $hint');
            }else{
              print('registered successfully');
            };
          },
          decoration: InputDecoration(
            hintText: hint,
            contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            border: InputBorder.none,
          ),
        ),
      ),
    );
  }
}
