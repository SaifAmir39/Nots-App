import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart' show BlocBuilder;
import 'package:notesapp/Modles/Note%20Modle.dart';
import 'package:notesapp/NotesCubit/NotesCubite.dart';
import 'package:notesapp/NotesCubit/NotesCubitsState.dart';
import 'package:notesapp/Widgts/Coustomiteam.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class listviwewidgt extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotesCubite, NotesState>(
      builder: (context, state) {
        List<NoteModle>Notes=BlocProvider.of<NotesCubite>(context).Noteslist??[];


        return ListView.builder(
          itemCount:Notes.length,
          padding: EdgeInsets.zero,
          itemBuilder: (context, index) {

            return Padding(
              padding: EdgeInsets.symmetric(vertical: 8),
              child: Coustomiteam(
                note: Notes[index],

              ),
            );
          },
        );
      },
    );
    throw UnimplementedError();
  }
}
