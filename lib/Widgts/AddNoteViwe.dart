import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:notesapp/AddNotecubit/Add Notes.dart';
import 'package:notesapp/AddNotecubit/Add Note State.dart';
import 'package:notesapp/Widgts/Addn Note Form.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class Addviwenote extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return  BlocConsumer<AddNoteCubit, AddNoteState>(
        listener: (context, state) {
          if (state is AddNoteSuccessState) {
            Navigator.pop(context);
          }
          if (state is AddNoteFailure) {
            print("falied${state.errMessage}");
          }
        },
        builder: (context,state) {

        return  AbsorbPointer(

          absorbing: state is AddNoteLoadingState ?true :false,
          child: SingleChildScrollView(
                child: Padding(padding: EdgeInsets.only(left: 8,right: 8,

                bottom: MediaQuery.of(context).viewInsets.bottom,
                ),

                  child: AddnNoteForm(),
                ),



            ),
        );

        }

    );
    throw UnimplementedError();
  }
}
