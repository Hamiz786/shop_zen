import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:shop_zen/Onboarding&Login/ShopZen_Login_Button.dart';

class DashBoard extends StatefulWidget {
  const DashBoard({super.key});

  @override
  State<DashBoard> createState() => _DashBoardState();
}

class _DashBoardState extends State<DashBoard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 120),
            child: Lottie.asset(
              "assets/animation/shopping.json",
              height: 350,
              width: 400,
            ),
          ),
          SizedBox(height: 10),
          Text(
            "Welcome To ShopZen  ",
            style: TextStyle(
              color: Colors.black,
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 5),
          Text(
            "Your one-stop destination for hassle-\n              free online shopping",
            style: TextStyle(color: Colors.grey.shade700, fontSize: 15),
          ),
          SizedBox(height: 80),
          ElevatedButton(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => loginButton()),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFF4C34E9),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              padding: EdgeInsets.symmetric(horizontal: 120, vertical: 15),
            ),
            child: Text("Get Started", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
