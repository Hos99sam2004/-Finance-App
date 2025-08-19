import 'dart:async';
import 'package:finance/colors.dart';
import 'package:finance/pages/SplashOnboarding/onboarding.dart';
import 'package:finance/pages/home/home.dart';
// import 'package:finance/pages/home/home.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hive/hive.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
   var onboardingDone = Hive.box("darkModeBox").get("onboardingDone", defaultValue: false);
  @override
  void initState() {
    super.initState();
     Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => onboardingDone ? const FHome() : Onboarding()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              child: SvgPicture.asset(
                'asset/logos.svg',
                width: 300,
                height: 300,
              ),
            ),
            SizedBox(height: 20),
            Text(
              "Finance",
              style: TextStyle(fontSize: 30, color: kPrimaryGreen),
            ),
          ],
        ),
      ),
    );
  }
}
