import 'package:flutter/material.dart';

// ignore: must_be_immutable
class BorderShadow extends StatelessWidget {
  BorderShadow({super.key, required this.child});

  Widget? child;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.5),
            offset: Offset(3, 3),
            blurRadius: 15,
            spreadRadius: 2,
          )
        ],
      ),
      child: child
    );
  }
}