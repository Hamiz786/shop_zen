import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:shop_zen/Location/ShopZen_Location_Button.dart';
import 'package:shop_zen/forgotPaswrod.dart';

import '../logout.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  bool _obscurePassword = true;
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  final FirebaseAuth Auth = FirebaseAuth.instance;

  void signin() async {
    try {
      await Auth.signInWithEmailAndPassword(
        email: emailcontroller.text.toString().trim(),
        password: passwordcontroller.text.toString(),
      );
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Login Successful"),
          backgroundColor: Colors.green,
          showCloseIcon: true,
          duration: Duration(seconds: 5),
        ),
      );
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => logoutpage()),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Login Failed: ${e.toString()}"),
          backgroundColor: Colors.red,
          showCloseIcon: true,
          duration: Duration(seconds: 5),
        ),
      );
    }
  }
  @override
  void dispose() {
    // TODO: implement dispose
    emailcontroller.dispose();
    passwordcontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 50, right: 170),
            child: Text(
              "Login to Email",
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 50, right: 300),
            child: Text("Email"),
          ),
          SizedBox(height: 5),
          Padding(
            padding: const EdgeInsets.only(right: 10, left: 10),
            child: TextFormField(
              controller: emailcontroller,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(7),
                ),
                hintText: "Enter Your Email",
                hintStyle: TextStyle(color: Colors.grey),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(7),
                  borderSide: BorderSide(color: Colors.black, width: 1),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(7),
                  borderSide: BorderSide(color: Colors.red, width: 1),
                ),
              ),
            ),
          ),
          SizedBox(height: 5),
          Padding(
            padding: const EdgeInsets.only(right: 270),
            child: Text("Password"),
          ),
          SizedBox(height: 5),
          Padding(
            padding: const EdgeInsets.only(right: 10, left: 10),
            child: TextFormField(
              controller: passwordcontroller,
              obscureText: _obscurePassword,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(7),
                ),
                hintText: "Enter Your Password",
                hintStyle: TextStyle(color: Colors.grey),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(7),
                  borderSide: BorderSide(color: Colors.black, width: 1),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(7),
                  borderSide: BorderSide(color: Colors.red, width: 1),
                ),
                suffixIcon: IconButton(
                  icon: Icon(
                    _obscurePassword ? Icons.visibility_off : Icons.visibility,
                    color: Colors.grey,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscurePassword = !_obscurePassword;
                    });
                  },
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 220),
            child: TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ForgotForm()),
                );
              },
              child: Text(
                "Forgot Password?",
                style: TextStyle(color: Colors.black),
              ),
            ),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              // showModalBottomSheet(
              //   context: context,
              //   backgroundColor: Colors.white,
              //   builder: (context) {
              //     return DraggableScrollableSheet(
              //       initialChildSize: 0.5,
              //       maxChildSize: 0.5,
              //       minChildSize: 0.2,
              //       builder: (context, scrollController) {
              //         return Column(
              //           children: [
              //             Icon(
              //               Icons.done_outline,
              //               color: Colors.green,
              //               size: 45,
              //             ),
              //             SizedBox(height: 30),
              //             Text(
              //               "Login Successful!",
              //               style: TextStyle(
              //                 fontWeight: FontWeight.bold,
              //                 fontSize: 25,
              //               ),
              //             ),
              //             SizedBox(height: 50),
              //             ElevatedButton(
              //               onPressed: () {},
              //               style: ElevatedButton.styleFrom(
              //                 backgroundColor: Color(0xFF4C34E9),
              //                 shape: RoundedRectangleBorder(
              //                   borderRadius: BorderRadius.circular(10),
              //                 ),
              //                 padding: EdgeInsets.symmetric(
              //                   horizontal: 150,
              //                   vertical: 15,
              //                 ),
              //               ),
              //               child: Text(
              //                 "Done",
              //                 style: TextStyle(color: Colors.white),
              //               ),
              //             ),
              //           ],
              //         );
              //       },
              //     );
              //   },
              // );
              signin();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFF4C34E9),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              padding: EdgeInsets.symmetric(horizontal: 150, vertical: 15),
            ),
            child: Text("Login", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
