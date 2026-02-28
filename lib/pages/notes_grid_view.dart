import 'package:day1/models/note_model.dart';
import 'package:day1/pages/add_note_page.dart';
import 'package:day1/pages/notes_service.dart';
import 'package:day1/widgets/note_box.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';

class NotesGridView extends StatelessWidget {
  const NotesGridView({super.key});

  @override
  Widget build(BuildContext context) {
    final Box<NoteModel> notesBox = Hive.box<NoteModel>('notes');
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 10,
          crossAxisSpacing: 11,
          childAspectRatio: 157 / 125,
        ),
        itemCount: notesBox.length,
        itemBuilder: (context, index) {
          final NoteModel note = notesBox.getAt(index)!;
          return GestureDetector(
            onTap: () {
              showModalBottomSheet(
                isScrollControlled: true,
                context: context,
                builder: (context) => AddNotePage(index: index),
              );
            },
            child: NoteBox(
              note: note,
              onStatusTap: () => NotesService().toggleDone(index),
            ),
          );
        },
      ),
    );
  }
}
