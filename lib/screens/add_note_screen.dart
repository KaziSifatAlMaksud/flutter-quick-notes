import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/note_controller.dart';
import '../models/note.dart';

class AddNoteScreen extends StatelessWidget {
  AddNoteScreen({super.key});

  final NoteController controller = Get.find();

  final _formKey = GlobalKey<FormState>();

  final titleController = TextEditingController();
  final descController = TextEditingController();
  final priorityController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Note")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: titleController,
                decoration: const InputDecoration(labelText: "Title"),
                validator: (value) =>
                value!.isEmpty ? "Enter title" : null,
              ),
              TextFormField(
                controller: descController,
                decoration: const InputDecoration(labelText: "Description"),
                validator: (value) =>
                value!.isEmpty ? "Enter description" : null,
              ),
              TextFormField(
                controller: priorityController,
                decoration: const InputDecoration(labelText: "Priority"),
                validator: (value) =>
                value!.isEmpty ? "Enter priority" : null,
              ),
              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final note = Note(
                      title: titleController.text,
                      description: descController.text,
                      priority: priorityController.text,
                      date: DateTime.now().toString().split(" ")[0],
                    );

                    controller.addNote(note);
                    Get.back();
                  }
                },
                child: const Text("Save"),
              )
            ],
          ),
        ),
      ),
    );
  }
}