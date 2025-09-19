import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:shop_zen/Onboarding&Login/ShopZen_Login_Form.dart';

class logoutpage extends StatefulWidget {
  const logoutpage({super.key});

  @override
  State<logoutpage> createState() => _logoutpageState();
}

class _logoutpageState extends State<logoutpage> {
  FirebaseAuth Auth = FirebaseAuth.instance;

  void logout() {
    Auth.signOut();

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => LoginForm()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellow,
      body: SafeArea(
        child: Column(
          children: [
            Text("HomePage"),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                logout();
              },
              child: Text('LOGOUT'),
            ),
          ],
        ),
      ),
    );
  }
}
