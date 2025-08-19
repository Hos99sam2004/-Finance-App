
import 'package:flutter/material.dart';

class Rows extends StatelessWidget {
  final BorderRadiusGeometry? borderRadius1;
  final BorderRadiusGeometry? borderRadius2;
  final String? title;
  final String? value;
  final Color? color;

  Rows({
    super.key,
    this.borderRadius1,
    this.borderRadius2,
    this.title,
    this.value,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 4,
          child: Container(
            height: 100,
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: borderRadius1,
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 25, top: 10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title!,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: Colors.white70,
                    ),
                  ),
                  Text(
                    value!,
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        Expanded(
          flex: 1,
          child: Container(
            height: 100,
            decoration: BoxDecoration(
              color: color,
              borderRadius: borderRadius2,
            ),
          ),
        ),
      ],
    );
  }
}

