import 'package:flutter/material.dart';
import 'package:shop_zen/Onboarding&Login/ShopZen_Login_Button.dart';

import 'ShopZen_SignUp_Form.dart';


class SignupButton extends StatefulWidget {
  const SignupButton({super.key});

  @override
  State<SignupButton> createState() => _SignupButtonState();
}

class _SignupButtonState extends State<SignupButton> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 80, right: 120),
            child: Text(
              "SignUp to ShopZen",
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(height: 30),
          OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(5),
              ),
              padding: EdgeInsets.symmetric(horizontal: 80, vertical: 12),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      "assets/icons/search.png",
                      height: 20,
                      width: 20,
                    ),
                    SizedBox(width: 10),
                    Text(
                      "SignUp with Google",
                      style: TextStyle(color: Colors.black),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 10),
          OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(5),
              ),
              padding: EdgeInsets.symmetric(horizontal: 82, vertical: 8),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.apple, size: 27, color: Colors.black),
                    SizedBox(width: 10),
                    Text(
                      "SignUp with Apple",
                      style: TextStyle(color: Colors.black),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 40),
          Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(left: 25),
                  child: Divider(color: Colors.grey, thickness: 1),
                ),
              ),
              Padding(padding: EdgeInsets.symmetric(horizontal: 5)),
              Text("Or  "),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(right: 25),
                  child: Divider(color: Colors.grey, thickness: 1),
                ),
              ),
            ],
          ),
          SizedBox(height: 40),
          ElevatedButton(
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context)=>signupbutton()));
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFF4C34E9),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              padding: EdgeInsets.symmetric(horizontal: 110, vertical: 15),
            ),
            child: Text(
              "SignUp with Email",
              style: TextStyle(color: Colors.white),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 250, left: 55),
            child: Row(
              children: [
                Text(
                  "Already have an account?",
                  style: TextStyle(color: Colors.grey),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>loginButton()));
                  },
                  style: TextButton.styleFrom(padding: EdgeInsets.zero),
                  child: Text(
                    "Log in",
                    style: TextStyle(
                      decoration: TextDecoration.underline,
                      decorationColor: Color(0xFF4C34E9),
                      decorationThickness: 2,
                      height: 1.5,
                    ),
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
