import 'package:flutter/material.dart';

// ignore: must_be_immutable
class MyBox extends StatelessWidget {
  MyBox({super.key, required this.width, required this.height, this.child});

  double? width;
  double? height;
  Widget? child;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment(0.3, 0.3),
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.black,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.5),
            offset: Offset(0, 3),
            blurRadius: 15,
            spreadRadius: 5,
          ),
        ],
      ),
      child: child,
    );
  }
}
