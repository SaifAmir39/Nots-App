import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:notesapp/Modles/Note%20Modle.dart';
import 'package:notesapp/NotesCubit/NotesCubitsState.dart';

class NotesCubite extends Cubit<NotesState>{
  NotesCubite():super(NoteInitial());
  List<NoteModle>?Noteslist;


  ReedNotes(){

   var NotsBox= Hive.box<NoteModle>("NotsBox");
   Noteslist=NotsBox.values.toList();

emit(NoteSuccessState());






  }


}