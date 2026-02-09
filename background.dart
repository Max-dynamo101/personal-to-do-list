import 'package:flutter/material.dart';
import 'package:log_in_page/components/box.dart';

// ignore: must_be_immutable
class Background extends StatelessWidget {
  Background({super.key, required this.child, this.arrowIcon});

  Widget? child;
  Widget? arrowIcon;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white
      ),
      child: Stack(
        children: [
          Positioned(
            top: -100,
            left: -100,
            child: MyBox(
              width: 250, 
              height: 250, 
              child: arrowIcon,
            ),
          ),
      
          Center(child: child),
      
          Positioned(
            bottom: -150,
            right: -150,
            child: MyBox(
              width: 250, 
              height: 250
            ),
          ),
        ],
      ),
    );
  }
}
