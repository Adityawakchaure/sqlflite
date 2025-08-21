import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NoteDetailScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Receiving arguments passed via Get.toNamed() or Get.to()
    final Map<String, dynamic> noteData = Get.arguments;

    return Scaffold(
      appBar: AppBar(
        title: Text("Note Details"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              noteData['title'] ?? '',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Text(
              noteData['description'] ?? '',
              style: TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}
