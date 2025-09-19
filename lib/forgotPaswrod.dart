import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:shop_zen/Location/ShopZen_Location_Button.dart';
import 'package:shop_zen/Onboarding&Login/ShopZen_Login_Form.dart';

class ForgotForm extends StatefulWidget {
  const ForgotForm({super.key});

  @override
  State<ForgotForm> createState() => _ForgotFormState();
}

class _ForgotFormState extends State<ForgotForm> {
  TextEditingController emailcontroller = TextEditingController();
  final FirebaseAuth Auth = FirebaseAuth.instance;

  void forgotPassword() async {

    final email = emailcontroller.text.trim().toString();

    if (email.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Please enter your email."),
          backgroundColor: Colors.red,
          duration: Duration(seconds: 4),
        ),
      );
      return;
    }

    try {
       await Auth.sendPasswordResetEmail(
        email: email,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'ForgotPassword Email Sent Successfully / Please Check your Inbox or Spam Folder.',
          ),
          backgroundColor: Colors.green,
          showCloseIcon: true,
          duration: Duration(seconds: 6),
          closeIconColor: Colors.white,
        ),
      );

      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LoginForm(),));

    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Failed: ${e.toString()}',
          ),
          backgroundColor: Colors.red,
          showCloseIcon: true,
          duration: Duration(seconds: 6),
          closeIconColor: Colors.white,
        ),
      );
    }
  }

  @override
  void dispose() {
    emailcontroller.dispose();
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
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              forgotPassword();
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
