import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; 
import 'RegisterPage.dart';


class OutsideLockPage extends StatefulWidget {
  @override
  State<OutsideLockPage> createState() => _OutsideLockPageState();
}

class _OutsideLockPageState extends State<OutsideLockPage> {

  final TextEditingController nameController = TextEditingController();
  final TextEditingController regController = TextEditingController();
  final TextEditingController purposeController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  String currentDate = DateFormat('dd-MM-yyyy').format(DateTime.now());
  String currentTime = DateFormat('hh:mm a').format(DateTime.now());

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

          // 2. Right Top Corner Image (Profile icon)
          Positioned(
            top: 50,
            right: 20,
            child: CircleAvatar(
              radius: 40,
              backgroundColor: Colors.grey[200],
              child: Image.asset('lib/assets/image/per.jpeg'),
              // backgroundImage: AssetImage('lib/assets/image/profile.jpeg'),
            ),
          ),

          // 3. Main Form Content
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Form( 
             key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 100), // Space for top images

                // Name Input
                customTextField("Enter Name", nameController),
                
                // Register Number Input
                customTextField("Enter Register Number", regController),

                // Date (Read Only)
                customTextField(currentDate, null, isReadOnly: true),

                // Time (Read Only)
                customTextField(currentTime, null, isReadOnly: true),

                // Purpose Input
                customTextField("Enter Purpose", purposeController),

                SizedBox(height: 30),

                // Register Button
                SizedBox(
                  width: 200,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()){
                      print("Registered: ${nameController.text}");

                      Navigator.push(
                       context , MaterialPageRoute(builder: (context)=>RegisterPage()));
                      
                      }else{
                        print('Please fill all feilds');
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.lightBlueAccent,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    child: Text("Register", style: TextStyle(color: Colors.white, fontSize: 18)),
                  ),
                ),
              ],
            ),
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
          color:Colors.white54,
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
