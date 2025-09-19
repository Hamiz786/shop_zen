import 'package:flutter/material.dart';

import 'ShopZen_DashBoard.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _imageController;
  late Animation<Offset> _imageAnimation;

  @override
  void initState() {
    super.initState();

    _imageController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _imageAnimation = Tween<Offset>(
      begin: const Offset(-2, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _imageController,
      curve: Curves.easeOut,
    ));

    _imageController.forward();
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => DashBoard()),
      );
    });
  }

  @override
  void dispose() {
    _imageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    String text = "ShopZen";

    return Scaffold(
      backgroundColor:  Color(0xFF4C34E9),
      body: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SlideTransition(
              position: _imageAnimation,
              child: Image.asset(
                "assets/images/ChatGPT Image Aug 21, 2025, 08_39_38 PM.png",
                height: 80,
                width: 80,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(width: 10),
            Row(
              children: List.generate(text.length, (index) {
                return TweenAnimationBuilder(
                  tween: Tween<Offset>(
                    begin: const Offset(0, -1),
                    end: const Offset(0, 0),
                  ),
                  duration: Duration(milliseconds: 500 + (index * 200)),
                  curve: Curves.bounceOut,
                  builder: (context, Offset offset, child) {
                    return Transform.translate(
                      offset: Offset(0, offset.dy * 30),
                      child: Opacity(
                        opacity: offset.dy == 0 ? 1 : 0.7,
                        child: child,
                      ),
                    );
                  },
                  child: Text(
                    text[index],
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 40,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                );
              }),
            )
          ],
        ),
      ),
    );
  }
}
