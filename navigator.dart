import 'package:flutter/material.dart';


// ignore: must_be_immutable
class NavigateMessage extends StatefulWidget {
  String message;
  String whatToDo;
  Function()? onPressed;

  NavigateMessage({
    super.key,
    required this.message,
    required this.whatToDo,
    required this.onPressed
  });

  @override
  State<NavigateMessage> createState() => _NavigateMessageState();
}

class _NavigateMessageState extends State<NavigateMessage> {

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          widget.message,
          style: TextStyle(
            color: Colors.grey,
              decoration: TextDecoration.none,
              fontSize: 16,
              fontWeight: FontWeight.normal
          ),
        ),

        TextButton(
          onPressed: widget.onPressed,
          style: ButtonStyle(
            backgroundColor: WidgetStateColor.transparent,
            padding: WidgetStatePropertyAll(EdgeInsets.zero),
          ),
          child: Text(
            widget.whatToDo,
            style: TextStyle(
              color: Colors.blue,
              fontSize: 16,
              fontWeight: FontWeight.normal,
              decoration: TextDecoration.none,
            )
          )
        ),
      ]
    );
  }
}