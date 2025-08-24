import 'package:assignment10/pages/signin_page.dart';
import 'package:assignment10/pages/signup_page.dart';
import 'package:flutter/material.dart';

class welcomPage extends StatelessWidget {
  const welcomPage({super.key});

  @override
  Widget build(BuildContext context) {
    final size= MediaQuery.of(context).size;
    final height=size.height;
    final width= size.width;

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(child:
          Image.asset("assets/assignment image .jpg",fit: BoxFit.fill,)),

          Center(
            child: Column(
              children: [
                SizedBox(height: height*0.35,),
                Text("Enter Details", style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),),
                SizedBox(height: height*0.3,),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                    minimumSize: Size(200, 50),
                    shape: ContinuousRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),

                    onPressed:() {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context) =>SignupPage()));
                    },
                    child: Text("Next")),
              ],
            ),
          ),
       ],
      ),
    );
  }
}
