import 'package:finance/colors.dart';
import 'package:flutter/material.dart';

class Plus_minus extends StatefulWidget {
  final String title1;
  final String title2;
  final Color? color;
  final IconData? addIcon;
  final IconData? removeIcon;
  final void Function()? onTap1;
  final void Function()? onTap2;
  const Plus_minus({
    super.key,
    required this.title1,
    required this.title2,
    this.addIcon,
    this.removeIcon,
    required this.onTap1,
    required this.onTap2,
    this.color,
  });

  @override
  State<Plus_minus> createState() => _Plus_minusState();
}

class _Plus_minusState extends State<Plus_minus> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: InkWell(
              onTap: () {
                widget.onTap1!();
              },
              child: Container(
                height: 60,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: widget.color ?? kSeconderyGreen,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    widget.addIcon == null
                        ? SizedBox(width: 60)
                        : Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20.0,
                            ),
                            child: Icon(
                              widget.addIcon,
                              color: kPrimaryGreen,
                              size: 40,
                            ),
                          ),
                    Text(
                      widget.title1,
                      style: TextStyle(color: kBlackColor, fontSize: 20),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: InkWell(
              onTap: () {
                widget.onTap2!();
              },
              child: Container(
                alignment: Alignment.center,
                height: 60,
                decoration: BoxDecoration(
                  color: kSeconderyRed,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    widget.removeIcon == null
                        ? SizedBox(width: 60)
                        : Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20.0,
                            ),
                            child: Icon(
                              widget.removeIcon,
                              color: kPrimaryRed,
                              size: 40,
                            ),
                          ),
                    Text(
                      widget.title2,
                      style: TextStyle(color: kBlackColor, fontSize: 20),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
