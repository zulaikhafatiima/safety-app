import 'package:flutter/material.dart';
import 'dart:async';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  double opacity = 0.0;

  @override
  void initState() {
    super.initState();

    // Fade animation for splash icon
    Future.delayed(const Duration(milliseconds: 300), () {
      setState(() {
        opacity = 1.0;
      });
    });

    // Navigate to WelcomePage after 3 seconds
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(context, '/welcome');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background image
          SizedBox.expand(
            child: Image.asset(
              'asset/image/signup1.jpg', // <-- your background image path
              fit: BoxFit.cover,
            ),
          ),
          // Optional overlay to darken background for better visibility
          Container(
            color: Colors.black.withOpacity(0.3),
          ),
          // Splash icon
          Center(
            child: AnimatedOpacity(
              opacity: opacity,
              duration: const Duration(seconds: 2),
              child: Image.asset(
                'asset/image/splashIcon.jpg', // your splash icon path
                width: 140,
                height: 140,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
