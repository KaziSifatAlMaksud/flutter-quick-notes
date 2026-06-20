import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/note_controller.dart';
import '../models/note.dart';

class EditNoteScreen extends StatelessWidget {
  final int index;
  final Note note;

  EditNoteScreen({
    super.key,
    required this.index,
    required this.note,
  });

  final NoteController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    final titleController = TextEditingController(text: note.title);
    final descController = TextEditingController(text: note.description);
    final priorityController = TextEditingController(text: note.priority);

    return Scaffold(
      appBar: AppBar(title: const Text("Edit Note")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: "Title"),
            ),
            TextField(
              controller: descController,
              decoration: const InputDecoration(labelText: "Description"),
            ),
            TextField(
              controller: priorityController,
              decoration: const InputDecoration(labelText: "Priority"),
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                final updatedNote = Note(
                  title: titleController.text,
                  description: descController.text,
                  priority: priorityController.text,
                  date: note.date,
                );

                controller.updateNote(index, updatedNote);
                Get.back();
              },
              child: const Text("Update"),
            )
          ],
        ),
      ),
    );
  }
}