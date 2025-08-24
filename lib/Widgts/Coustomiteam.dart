import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notesapp/Modles/Note%20Modle.dart';
import 'package:notesapp/NotesCubit/NotesCubite.dart';
import 'package:notesapp/viwes/Edit Note View.dart';
import 'package:flutter/material.dart';

class Coustomiteam extends StatelessWidget {
  final NoteModle note;
Coustomiteam({required this.note});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) {
              return EditNoteview(note);
            },
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color:Color(note.color),

          borderRadius: BorderRadius.circular(16),
        ),

        child: Padding(
          padding: EdgeInsets.only(top: 24, bottom: 24, left: 16, right: 16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              ListTile(
                trailing: IconButton(
                  onPressed: () {
                    note.delete();
                    BlocProvider.of<NotesCubite>(context).ReedNotes();
                  },
                  icon: Icon(Icons.delete, color: Colors.black, size: 33),
                ),
                title: Text(
                  note.title,

                  style: TextStyle(fontSize: 26, color: Colors.black),
                ),
                subtitle: Text(
                  note.subtitle,
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.black.withOpacity(0.4),
                  ),
                ),
              ),
              Text(
                note.date,

                style: TextStyle(
                  color: Colors.black.withOpacity(0.4),
                  fontSize: 19,
                ),
              ),
            ],
          ),
        ),
      ),
    );
    throw UnimplementedError();
  }
}
