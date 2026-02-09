import 'package:flutter/material.dart';
import 'package:log_in_page/components/text_field.dart';

// ignore: must_be_immutable
class NewFolder extends StatefulWidget {
  NewFolder({
    super.key,
    this.newFolder,
    this.time,
    this.deleteFolder,
    this.cancel,
    this.save,
    this.controller,
    this.store,
  });

  String? newFolder;
  String? time;
  VoidCallback? deleteFolder;
  VoidCallback? cancel;
  VoidCallback? save;
  TextEditingController? controller;
  VoidCallback? store;

  @override
  State<NewFolder> createState() => _NewFolderState();
}

class _NewFolderState extends State<NewFolder> {
  @override
  Widget build(BuildContext context) {
    List<String> functions = ["Select", "Delete", "Rename"];

    // String? selectedMenu;nb

    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, "/todolist");
      },
      child: Container(
        height: 90,
        padding: EdgeInsets.all(20),
        margin: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 201, 201, 201),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.grey,
                  ),
                  child: Icon(Icons.folder, color: Colors.black),
                ),

                SizedBox(width: 10),

                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${widget.newFolder}',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),

                    Text(
                      '${widget.time}',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.black45,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            // SizedBox(width: 50),
            DropdownButton<String>(
              items: functions.map((function) {
                return DropdownMenuItem<String>(
                  value: function,
                  child: Text(
                    function,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                );
              }).toList(),
              dropdownColor: Colors.black,
              borderRadius: BorderRadius.circular(10),
              itemHeight: 50,
              menuWidth: 200,
              onChanged: (value) {
                if (value == "Delete") {
                  widget.deleteFolder?.call();
                } else if (value == "Rename") {
                  showDialog(
                    context: context,
                    builder: (context) {
                      widget.store?.call();

                      return TextFieldTwo(
                        textController: widget.controller,
                        functionOne: widget.cancel,
                        functionTwo: widget.save,
                        firstButton: "Cancel",
                        secondButton: "Save",
                        folderName: "Edit Folder",
                        folder: "Edit here...",
                        maxLength: 20,
                      );
                    },
                  );
                } else if (value == "Select") {
                  Navigator.pushNamed(context, "/todolist");
                }
              },
              icon: Icon(Icons.more_vert, color: Colors.black),
            ),
          ],
        ),
      ),
    );
  }
}

// ignore: must_be_immutable
class NewTask extends StatefulWidget {
  NewTask({super.key, this.newTask});

  String? newTask;

  @override
  State<NewTask> createState() => _NewTaskState();
}

class _NewTaskState extends State<NewTask> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 90,
      padding: EdgeInsets.all(20),
      margin: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 201, 201, 201),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Checkbox(value: false, onChanged: (context) {}),
          Text(
            '${widget.newTask}',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
