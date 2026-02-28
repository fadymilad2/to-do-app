import 'package:day1/models/note_model.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:intl/intl.dart';

class NotesService {
  final Box<NoteModel> _notesBox = Hive.box<NoteModel>('notes');

  void addNote({required String title, required String content}) {
    final String date = DateFormat('EEE, MMM, yyyy').format(DateTime.now());
    final NoteModel note = NoteModel(
      title: title,
      content: content,
      date: date,
      id: _notesBox.length,
    );
    _notesBox.add(note);
  }

  void editNote({
    required int index,
    required String title,
    required String content,
  }) {
    final String date = DateFormat('EEE, MMM, YYYY').format(DateTime.now());
    final NoteModel oldNote = _notesBox.getAt(index)!;
    final NoteModel note = NoteModel(
      title: title,
      content: content,
      date: date,
      id: oldNote.id,
      isDone: oldNote.isDone,
    );
    _notesBox.putAt(index, note);
  }

  void toggleDone(int index) {
    final NoteModel note = _notesBox.getAt(index)!;
    final NoteModel newNote = NoteModel(
      title: note.title,
      content: note.content,
      date: note.date,
      id: note.id,
      isDone: !note.isDone,
    );
    _notesBox.putAt(index, newNote);
  }

  void deleteNote(int index) {
    _notesBox.deleteAt(index);
  }
}
