import 'package:finance/colors.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable, camel_case_types
class kayPadItems extends StatefulWidget {
  void Function() onTap;
  final String title;
  kayPadItems({super.key, required this.onTap, required this.title});

  @override
  State<kayPadItems> createState() => _kayPadItemsState();
}

class _kayPadItemsState extends State<kayPadItems> {
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GestureDetector(
          onTap: widget.onTap,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: kBlackColor,
            ),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Text(
                  widget.title.toString(),
                  style: TextStyle(
                    color: kWhiteColor,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
