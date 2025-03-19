import 'dart:async';
import 'package:flutter/material.dart';
import 'package:jazz_clone/colors.dart';
import 'package:jazz_clone/view/home_page.dart';
import 'package:jazz_clone/view/number_pad.dart';
import 'package:jazz_clone/view/getstart_or_guest_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 2), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const GetstartOrGuestScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: darkblackColor,
      body: Stack(
        children: [
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/jazzlogo.png',
                  width: 200,
                  height: 200,
                ),
                const SizedBox(height: 20),
                const CircularProgressIndicator(
                  color: yellowColor,
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 0,
            left: width * 0.01,
            right: width * 0.01,
            child: ClipPath(
              clipper: CircularTopClipper(),
              child: Container(
                height: height * 0.2,
                width: width * 0.85,
                color: yellowColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CircularTopClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    double curveHeight = size.height * 1.2;

    path.moveTo(0, curveHeight);
    path.quadraticBezierTo(size.width / 2, 0, size.width, curveHeight);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
