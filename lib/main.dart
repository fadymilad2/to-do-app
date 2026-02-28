import 'package:day1/models/note_model.dart';
import 'package:flutter/material.dart';
import 'package:day1/pages/add_note_page.dart';
import 'package:day1/pages/home_page.dart';
import 'package:day1/pages/on_boarding_page.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(NoteModelAdapter());

  await Hive.openBox<NoteModel>('notes');

  await Hive.openBox('settings');
  runApp(NotesApp());
}

class NotesApp extends StatelessWidget {
  const NotesApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(375, 812),
      child: MaterialApp(
        theme: ThemeData(
          scaffoldBackgroundColor: Colors.white,
          appBarTheme: AppBarTheme(
            backgroundColor: Colors.white,
            elevation: 0,
            scrolledUnderElevation: 0,
          ),
        ),
        debugShowCheckedModeBanner: false,
        routes: {
          'onBoarding': (context) => OnBoardingPage(),
          'home': (context) => HomePage(),
          'addNote': (context) => AddNotePage(),
        },
        initialRoute:
            Hive.box('settings').get('isCompleted', defaultValue: false)
            ? 'home'
            : 'onBoarding',
        home: HomePage(),
      ),
    );
  }
}
