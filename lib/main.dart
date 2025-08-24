import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notesapp/AddNotecubit/Add%20Notes.dart';
import 'package:notesapp/AddNotecubit/bloc%20observer.dart';
import 'package:notesapp/viwes/NotesViwes.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'Modles/Note Modle.dart';
import 'package:notesapp/NotesCubit/NotesCubite.dart';

void main() async {
  await Hive.initFlutter();
  Hive.registerAdapter(NoteModleAdapter());
  await Hive.openBox<NoteModle>("NotsBox");

  Bloc.observer = SimpleBlocObserver();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider(create: (context) => AddNoteCubit()),
      BlocProvider(create: (context)=>NotesCubite()),
      ],


      child: MaterialApp(
        debugShowCheckedModeBanner: false,

        theme: ThemeData(brightness: Brightness.dark, fontFamily: "Poppins"),
        home: Notesviwe(),
      ),
    );
    throw UnimplementedError();
  }
}
