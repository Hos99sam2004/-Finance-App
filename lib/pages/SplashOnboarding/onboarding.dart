import 'package:finance/colors.dart';
// import 'package:finance/pages/SplashOnboarding/SplashScreen.dart';
import 'package:finance/pages/home/home.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  PageController pageController = PageController();
  List<page> Pages = [
    page(
      Url: "asset/finance1.png",
      title: "🏧المحفظة المالية💰",
      subtitle: "لحفظ المعاملات المالية الشخصية",
    ),
    page(
      Url: "asset/finance2.png",
      title: "🧐المتابعة المالية🤔",
      subtitle: "متابعة المعاملات المالية السابقة ",
    ),
    page(
      Url: "asset/finance3.png",
      title: "❤️EL_App❤️",
      subtitle: "سهل بسيط ومرن وسريع الاستخدام",
    ),
  ];
  int pageIndex = 0;

  bool islastpage = false;

  @override
  Widget build(BuildContext context) {
    var darkMode = Hive.box("darkModeBox").get("darkMode", defaultValue: false);
    return Scaffold(
      appBar: AppBar(
        actions: [
          TextButton(
            onPressed: () {
              pageController.jumpToPage(2);
              Future.delayed(Duration(seconds: 1)).then(
                (value) => Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => FHome()),
                  (route) => false,
                ),
              );
            },
            child: Text(
              "👉 Skip",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 24,
                color: darkMode ? kSeconderyGreen : kPrimaryGreen,
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                onPageChanged: (value) {
                  setState(() {
                    setState(() {
                      pageIndex = value;
                    });

                    if (value + 1 == Pages.length) {
                      setState(() {
                        islastpage = true;
                      });
                    } else {
                      setState(() {
                        islastpage = false;
                      });
                    }
                  });
                },
                physics: BouncingScrollPhysics(),
                itemCount: Pages.length,
                itemBuilder: (context, index) => Pages[index],
                controller: pageController,
              ),
            ),
            Row(
              children: [
                Text("${pageIndex + 1}/${Pages.length}"),
                Spacer(),
                ElevatedButton(
                  onPressed: () {
                    pageController.nextPage(
                      duration: Duration(seconds: 1),
                      curve: Curves.bounceIn,
                    );
                    if (islastpage == true) {
                     
                      Hive.box("darkModeBox").put("onboardingDone", true);
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => FHome()),
                        (route) => false,
                      );
                    }
                  },
                  child: Text(
                    islastpage ? "Get Started" : "Next",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      color: !darkMode ? kPrimaryGreen : kSeconderyRed,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class page extends StatefulWidget {
  final String Url;

  final String title;

  final String subtitle;

  const page({
    super.key,
    required this.Url,
    required this.title,
    required this.subtitle,
  });

  @override
  State<page> createState() => _pageState();
}

class _pageState extends State<page> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 30),
        Center(child: Image.asset(widget.Url, width: 300, height: 400)),
        Text(
          widget.title,
          style: TextStyle(
            fontSize: 40,
            fontWeight: FontWeight.bold,
            color: kPrimaryGreen,
          ),
        ),
        SizedBox(height: 30),
        Text(
          widget.subtitle,
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}
