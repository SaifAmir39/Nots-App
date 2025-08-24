import 'package:flutter/cupertino.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notesapp/Modles/Note%20Modle.dart';

import '../NotesCubit/NotesCubite.dart';
import '../Widgts/CoustomAppbar.dart';
import '../Widgts/Custom text field.dart';

class EditNoteviewbody extends StatefulWidget {
  final NoteModle note;

  EditNoteviewbody({required this.note});

  @override
  State<EditNoteviewbody> createState() => _EditNoteviewbodyState();
}

class _EditNoteviewbodyState extends State<EditNoteviewbody> {
  String ? title;
  String ? subtitle;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22),
      child: Column(
        children: [
          SizedBox(height: 50),
          CoustomAppbar(Title: "Edit Note",icon: Icons.check,onPressed: (){
            widget.note.title=title??widget.note.title;
            widget.note.subtitle=subtitle??widget.note.subtitle;
            widget.note.save();
            BlocProvider.of<NotesCubite>(context).ReedNotes();
            Navigator.pop(context);
          },),
          SizedBox(height: 30),
          Customtextfield(Hint: "Title", maxlins: 1,onChanged: (value){
            title =value;
          },),
          SizedBox(height: 40),
          Customtextfield(Hint: "Content", maxlins: 6,
          onChanged: (value){
            subtitle=value;

          },
          ),
        ],
      ),
    );

    throw UnimplementedError();
  }
}
