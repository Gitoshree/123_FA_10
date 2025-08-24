import 'package:assignment10/pages/signin_page.dart';
import 'package:flutter/material.dart';
import 'package:assignment10/pages/signup_page.dart';
class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Stack(
          children: [
        Positioned.fill(
        child: Image.asset("assets/assignment image .jpg",fit: BoxFit.fill,)
    ),
            Positioned(
              left: 10,
              top: 40,
              child: IconButton(onPressed: (
                  ){
                Navigator.popUntil(context, (route) => route.isFirst);
              }, icon: Icon(Icons.arrow_back_ios_new,color: Colors.white,)),
            ),
            Column(
                children: [
                  Expanded(
                    flex: 1,
                    child: SizedBox(
                      height: 10,
                    ),
                  ),
                  Expanded(
                    flex: 4,
                    child: Container(
                      padding: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.only(
                            topRight: Radius.circular(30),
                            topLeft: Radius.circular(30),
                          )
                      ),
                      child: Center(
                        child: Column(
                          children: [
                            Text("Get Started",
                              style: TextStyle(
                                  fontSize: 30,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.deepPurple
                              ),),
                            SizedBox(height: 20,),
                            TextField(
                              decoration: InputDecoration(
                                labelText: "Email",
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(20),
                                  borderSide: BorderSide(color: Colors.black),
                                ),
                              ),
                            ),
                            SizedBox(height: 15,),
                            TextField(
                              decoration: InputDecoration(
                                  labelText: "Password",
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(20),
                                    borderSide: BorderSide(color: Colors.black),
                                  )
                              ),
                            ),
                            SizedBox(height: 15),
                            TextField(decoration: InputDecoration(
                              labelText: "Confirm Password",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(20),
                                borderSide: BorderSide(color: Colors.black),
                              ),
                            ),),

                            SizedBox(height: 20,),
                            ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.deepPurple,
                                  foregroundColor: Colors.white,
                                  fixedSize: Size(200, 50),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                ),

                                onPressed:(){},
                                child: Text("Sign Up")
                            ),
                            SizedBox(height: 15,),
                            Center(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text("Already have an account?",
                                    style: TextStyle(
                                        fontSize: 15,
                                        color: Colors.black
                                    ),),
                                  TextButton(
                                    onPressed: () {
                                      Navigator.push(context,
                                          MaterialPageRoute(builder: (context) => signin()));
                                    },
                                    child: Text("Sign In",
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.deepPurple,
                                      ),
                                    ),
                                  )

                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ]
            ),
    ],
    ),
    );
  }
}
