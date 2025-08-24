import 'dart:ui';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:notesapp/AddNotecubit/Add Note State.dart';
import 'package:notesapp/Modles/Note Modle.dart';
import 'package:hive_flutter/hive_flutter.dart';
class AddNoteCubit extends Cubit<AddNoteState> {
  AddNoteCubit() : super(AddNoteInitial());
  Color color = Colors.yellow;

  Future Addnote(NoteModle note) async {
    note.color = color!.value;
    emit(AddNoteLoadingState());

    try {
      var Notebox = Hive.box<NoteModle>("NotsBox");
      await Notebox.add(note);
      emit(AddNoteSuccessState());
    } catch (e) {
      emit(AddNoteFailure(e.toString()));
    }
  }
}
