import 'package:flutter/material.dart';

// ignore: must_be_immutable
class MyButton extends StatelessWidget {
  MyButton({super.key, required this.text, required this.onTap});

  String text;
  GestureTapCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 100,
        height: 50,
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.5),
              offset: Offset(0, 3),
              blurRadius: 15,
              spreadRadius: 5,
            ),
          ],
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
              fontStyle: FontStyle.italic,
              decoration: TextDecoration.none,
            ),
          ),
        ),
      ),
    );
  }
}

// ignore: must_be_immutable
class MyButton2 extends StatelessWidget {
  MyButton2({super.key, this.buttonName, this.fontColor, this.backgroundColor, this.onTap});

  String? buttonName;
  Color? fontColor;
  Color? backgroundColor;
  GestureTapCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 100,
        height: 35,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: backgroundColor
        ),
        child: Center(
          child: Text(
            "$buttonName",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: fontColor
            ),
          ),
        ),
      ),
    );
  }
}
