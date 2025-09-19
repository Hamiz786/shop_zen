import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:shop_zen/Location/ShopZen_Location_Searching.dart';

class locationButton extends StatefulWidget {
  const locationButton({super.key});

  @override
  State<locationButton> createState() => _locationButtonState();
}

class _locationButtonState extends State<locationButton> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 200),
              child: Lottie.asset("assets/animation/Map pin location.json",width: 160)
            ),
            Text(
              "What is Your Location?",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 15),
            Text(
              "We need to know your location in order to\n              suggest nearby services",
              style: TextStyle(color: Colors.grey),
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF4C34E9),
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 90, vertical: 13),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text("Allow Location Access"),
            ),SizedBox(height: 10,),
            TextButton(onPressed: (){Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>locationSearching()));}, child: Text("Enter Location Manually",style: TextStyle(color: Color(0xFF4C34E9)),))
          ],
        ),
      ),
    );
  }
}
