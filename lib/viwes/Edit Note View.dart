import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:notesapp/Modles/Note%20Modle.dart';

import 'package:notesapp/Widgts/EditNoteviewbody.dart';

class EditNoteview extends StatelessWidget {
  final NoteModle note;
  EditNoteview( this.note);
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: EditNoteviewbody(note: note,));

    throw UnimplementedError();
  }
}
