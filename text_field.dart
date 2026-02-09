import 'package:flutter/material.dart';
import 'package:log_in_page/components/button.dart';
import 'package:log_in_page/components/shadow.dart';

// ignore: must_be_immutable
class TextBox extends StatefulWidget {
  const TextBox({
    super.key,
    required this.string,
    required this.icon,
    required this.isHidden,
    required this.controller,
    this.onChanged,
    this.focusNode,
  });

  final String string;
  final Widget? icon;
  final bool isHidden;
  final TextEditingController? controller;
  final Function(String)? onChanged;
  final FocusNode? focusNode;

  @override
  State<TextBox> createState() => _TextBoxState();
}

class _TextBoxState extends State<TextBox> {
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return Center(
      child: Material(
        child: Padding(
          padding: EdgeInsets.only(
            left: width < 600
                ? 16
                : width < 1100
                ? 150
                : 400,
            right: width < 600
                ? 16
                : width < 1100
                ? 150
                : 400,
          ),
          child: BorderShadow(
            child: TextField(
              focusNode: widget.focusNode,
              onChanged: widget.onChanged,
              obscureText: widget.isHidden,
              controller: widget.controller,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                suffixIcon: widget.icon,
                label: Text(widget.string),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ignore: must_be_immutable
class TextFieldTwo extends StatefulWidget {
  TextFieldTwo({
    super.key,
    this.textController,
    this.functionOne,
    this.functionTwo,
    this.firstButton,
    this.secondButton,
    this.maxLength,
    this.folder,
    this.folderName
  });

  TextEditingController? textController;
  VoidCallback? functionOne;
  VoidCallback? functionTwo;
  String? firstButton;
  String? secondButton;
  int? maxLength;
  String? folderName;
  String? folder;

  @override
  State<TextFieldTwo> createState() => _TextFieldTwoState();
}

class _TextFieldTwoState extends State<TextFieldTwo> {
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text("${widget.folderName}"),
      titleTextStyle: TextStyle(color: Colors.white),
      backgroundColor: Colors.black,
      // contentPadding: EdgeInsets.only(right: 50, left: 50),
      content: SizedBox(
        width: 400,
        height: 130,
        //   child: Padding(
        //     padding: const EdgeInsets.all(15),
        child: Column(
          // mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            TextField(
              maxLength: widget.maxLength,
              buildCounter:
                  (
                    context, {
                    required currentLength,
                    required isFocused,
                    required maxLength,
                  }) {
                    return Text(
                      '$currentLength / $maxLength',
                      style: TextStyle(color: Colors.white, fontSize: 14),
                    );
                  },
              style: TextStyle(color: Colors.white, fontSize: 16),
              controller: widget.textController,
              decoration: InputDecoration(
                labelText: "${widget.folder}",
                labelStyle: TextStyle(
                  color: Colors.white,
                  // fontWeight: FontWeight.bold
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                  //               gapPadding: 8,
                ),
              ),
            ),

            SizedBox(height: 15),

            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                MyButton2(
                  buttonName: '${widget.firstButton}',
                  fontColor: Colors.white,
                  backgroundColor: Colors.transparent,
                  onTap: widget.functionOne,
                ),

                SizedBox(width: 5),

                MyButton2(
                  buttonName: '${widget.secondButton}',
                  fontColor: Colors.black,
                  backgroundColor: Colors.white,
                  onTap: widget.functionTwo,
                ),
              ],
            ),
          ],
        ),
        //   ),
      ),
    );
  }
}
