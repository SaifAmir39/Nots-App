import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notesapp/NotesCubit/NotesCubite.dart';
import 'package:notesapp/Widgts/AddNoteViwe.dart';
import 'package:notesapp/Widgts/sacfoldbody.dart';

class Notesviwe extends StatefulWidget {
  @override
  State<Notesviwe> createState() => _NotesviweState();


}


class _NotesviweState extends State<Notesviwe> {
  void initState(){
    BlocProvider.of<NotesCubite>(context).ReedNotes();
    setState(() {

    });
    super.initState();

  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Sacfoldbody(),
      floatingActionButton: FloatingActionButton(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        backgroundColor: Color(0xff62FDC7),

        child: Icon(Icons.add, color: Colors.black, size: 28),
        onPressed: () {
          showModalBottomSheet(
isScrollControlled: true,

            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20,),
            ),
            context: context,
            builder: (context) {

              return Addviwenote();
            },
          );
        },
      ),
    );
    throw UnimplementedError();
  }
}
