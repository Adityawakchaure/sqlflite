import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../data/local/DBHelper.dart';

class NoteInputScreen extends StatefulWidget {
  @override
  State<NoteInputScreen> createState() => _NoteInputScreenState();
}

class _NoteInputScreenState extends State<NoteInputScreen> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descController = TextEditingController();

  DBHelper? dbRef;

  @override
  void initState() {
    super.initState();
    dbRef = DBHelper.getInstance();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,  // helps avoid overflow when keyboard shows
      appBar: AppBar(
        title: Text('Add Note'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(          // <-- Added SingleChildScrollView here
          child: Column(
            children: [
              /// Title Input
              TextField(
                controller: titleController,
                decoration: InputDecoration(
                  labelText: 'Note Title',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 16),

              /// Description Input
              TextField(
                controller: descController,
                decoration: InputDecoration(
                  labelText: 'Description',
                  border: OutlineInputBorder(),
                ),
                maxLines: 13,                     // max lines as you wanted
              ),
              SizedBox(height: 24),

              /// Save Button
              ElevatedButton(
                onPressed: () async {
                  String title = titleController.text.trim();
                  String description = descController.text.trim();

                  if (title.isNotEmpty && description.isNotEmpty) {
                    bool chek = await dbRef!.addNote(
                      mTitle: title,
                      mDiscription: description,
                    );

                    if (chek) {
                      await Future.delayed(Duration(seconds: 1));
                      Get.back(result: {'save_result': chek});
                      Get.snackbar(
                        "Validation",
                        "Save Successful",
                        backgroundColor: Colors.transparent,
                        colorText: Colors.black,
                      );
                    }
                  } else {
                    Get.snackbar(
                      "Validation",
                      "Both fields are required",
                      backgroundColor: Colors.transparent,
                      colorText: Colors.black,
                    );
                  }
                },
                child: Text('Save Note'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
