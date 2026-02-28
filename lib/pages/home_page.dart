import 'package:day1/models/note_model.dart';
import 'package:day1/pages/add_note_page.dart';
import 'package:day1/pages/notes_grid_view.dart';
import 'package:flutter/material.dart';
import 'package:day1/widgets/empty_home.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Notes',
          style: TextStyle(
            fontSize: 30,
            fontFamily: 'Otama',
            fontWeight: FontWeight.w400,
            color: Colors.black,
          ),
        ),
      ),
      body: ValueListenableBuilder(
        valueListenable: Hive.box<NoteModel>('notes').listenable(),
        builder: (context, box, child) {
          return box.isEmpty ? const EmptyHome() : NotesGridView();
        },
      ),
      floatingActionButton: ElevatedButton(
        onPressed: () {
          showModalBottomSheet(
            isScrollControlled: true,
            context: context,
            builder: (context) => const AddNotePage(),
          );
        },
        style: ElevatedButton.styleFrom(
          elevation: 10,
          minimumSize: Size(70.w, 70.h),
          backgroundColor: Color(0xff04332D),
          shape: CircleBorder(),
        ),
        child: Icon(Icons.add, size: 38.w, color: Colors.white),
      ),
    );
  }
}
