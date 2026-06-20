import 'package:get/get.dart';
import '../models/note.dart';
import '../services/storage_service.dart';

class NoteController extends GetxController {
  var notes = <Note>[].obs;

  @override
  void onInit() {
    loadNotes();
    super.onInit();
  }

  void loadNotes() async {
    notes.value = await StorageService.getNotes();
  }

  void addNote(Note note) {
    notes.add(note);
    StorageService.saveNotes(notes);
  }

  void deleteNote(int index) {
    notes.removeAt(index);
    StorageService.saveNotes(notes);
  }

  void updateNote(int index, Note note) {
    notes[index] = note;
    StorageService.saveNotes(notes);
  }

  void searchNotes(String query) {
    if (query.isEmpty) {
      loadNotes();
    } else {
      notes.value = notes
          .where((n) => n.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
  }
}