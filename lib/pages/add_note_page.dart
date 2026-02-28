import 'package:day1/models/note_model.dart';
import 'package:day1/pages/notes_service.dart';
import 'package:day1/widgets/action_button.dart';
import 'package:day1/widgets/custom_back_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';

class AddNotePage extends StatefulWidget {
  const AddNotePage({super.key, this.index});
  final int? index;

  @override
  State<AddNotePage> createState() => _AddNotePageState();
}

class _AddNotePageState extends State<AddNotePage> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController contentController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final NotesService _notesService = NotesService();
  bool _isReadOnly = false;

  @override
  void initState() {
    super.initState();
    if (widget.index != null) {
      _isReadOnly = true;
      final NoteModel note = Hive.box<NoteModel>('notes').getAt(widget.index!)!;
      titleController.text = note.title;
      contentController.text = note.content;
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: CustomBackButton(),

          actions: [
            ActionButton(
              onPressed: _isReadOnly ? _showOptionsSheet : _addNote,
              isEdit: _isReadOnly,
            ),
          ],
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  readOnly: _isReadOnly,
                  maxLength: 10,
                  controller: titleController,
                  style: TextStyle(
                    fontSize: 24.sp,
                    fontFamily: 'Otama',
                    fontWeight: FontWeight.w400,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Title',
                    hintStyle: TextStyle(
                      fontSize: 24.sp,
                      fontFamily: 'Otama',
                      color: const Color(0xff9A9A9A),
                    ),
                    border: InputBorder.none,
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a title';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10.h),
                Expanded(
                  child: TextFormField(
                    readOnly: _isReadOnly,
                    controller: contentController,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontFamily: 'Roboto',
                      fontWeight: FontWeight.w400,
                    ),
                    maxLines: null,
                    expands: true,
                    textAlignVertical: TextAlignVertical.top,
                    decoration: InputDecoration(
                      hintText: 'Type something...',
                      hintStyle: TextStyle(
                        fontSize: 16.sp,
                        fontFamily: 'Roboto',
                        color: const Color(0xff9A9A9A),
                      ),
                      border: InputBorder.none,
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter content';
                      }
                      return null;
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _addNote() {
    if (_formKey.currentState!.validate()) {
      final String title = titleController.text;
      final String content = contentController.text;
      if (widget.index != null) {
        _notesService.editNote(
          index: widget.index!,
          title: title,
          content: content,
        );
      } else {
        _notesService.addNote(title: title, content: content);
      }

      Navigator.pop(context);
    }
  }

  void _showOptionsSheet() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(20.w),
          height: 167.h,
          width: 360.w,
          child: Column(
            children: [
              Text(
                "What Do You want to Do",
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                  fontFamily: 'Otama',
                ),
              ),
              SizedBox(height: 20.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Column(
                    children: [
                      IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                          setState(() {
                            _isReadOnly = false;
                          });
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          shape: CircleBorder(
                            side: BorderSide(
                              color: Color(0xff04332D),
                              width: 2.w,
                            ),
                          ),
                        ),
                        icon: Icon(
                          Icons.mode_edit_outlined,
                          color: Color(0xff04332D),
                          size: 26.w,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        "Edit",
                        style: TextStyle(
                          color: Color(0xff827D89),
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'Otama',
                        ),
                      ),
                    ],
                  ),
                  SizedBox(width: 60.w),
                  Column(
                    children: [
                      IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                          _showDeleteSheet();
                        },

                        icon: Icon(
                          Icons.delete_outline,
                          color: Color(0xffCE3A54),
                          size: 26.w,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        "Delete",
                        style: TextStyle(
                          color: Color(0xff827D89),
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'Otama',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  void _showDeleteSheet() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(20.w),
          height: 167.h,
          width: 360.w,
          child: Column(
            children: [
              Text(
                "Are you sure to delete ?",
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                  fontFamily: 'Otama',
                ),
              ),
              SizedBox(height: 20.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Column(
                    children: [
                      IconButton(
                        onPressed: () {
                          _notesService.deleteNote(widget.index!);
                          Navigator.pop(context);
                          Navigator.pop(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          shape: CircleBorder(
                            side: BorderSide(
                              color: Color(0xff6A3EA1),
                              width: 2.w,
                            ),
                          ),
                        ),
                        icon: Icon(
                          Icons.check,
                          color: Color(0xff6A3EA1),
                          size: 26.w,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        "Delete",
                        style: TextStyle(
                          color: Color(0xff827D89),
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'Otama',
                        ),
                      ),
                    ],
                  ),
                  SizedBox(width: 60.w),
                  Column(
                    children: [
                      IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },

                        icon: Icon(Icons.cancel_rounded, size: 26.w),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        "Cancel",
                        style: TextStyle(
                          color: Color(0xff827D89),
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'Otama',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
