import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notesapp/AddNotecubit/Add%20Note%20State.dart';
import 'package:notesapp/Modles/Note%20Modle.dart';
import 'package:notesapp/NotesCubit/NotesCubite.dart';
import 'package:notesapp/Widgts/CustomAddbutton.dart';
import 'package:notesapp/Widgts/Custom text field.dart';
import 'package:notesapp/AddNotecubit/Add Notes.dart';
import 'package:notesapp/Widgts/custom Viwe Colors.dart';
import 'package:bloc/bloc.dart';
import 'package:intl/intl.dart';

class AddnNoteForm extends StatefulWidget {
  @override
  State<AddnNoteForm> createState() => _AddnNoteFormState();

}


class _AddnNoteFormState extends State<AddnNoteForm> {
  GlobalKey<FormState> formstate = GlobalKey();
  AutovalidateMode autovalidatemode = AutovalidateMode.disabled;
  String? title;
  String? subtitle;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formstate,
      autovalidateMode: autovalidatemode,
      child: Column(
        children: [
          SizedBox(height: 35),
          Customtextfield(
            Hint: "Title",
            maxlins: 1,
            onSaved: (value) {
              title = value;
            },
          ),
          SizedBox(height: 20),

          Customtextfield(
            Hint: "content",
            maxlins: 8,
            onSaved: (value) {
              subtitle = value;
            },
          ),
          SizedBox(height: 80),
          SizedBox(
            height: 38*2,
            child:CustomcolorsListviwe(),

          ),
          SizedBox(height: 80),

          BlocBuilder<AddNoteCubit, AddNoteState>(
            builder: (context, state) {

              return  CustomAddbutton(
                isloading:state is AddNoteLoadingState ?true:false,
                onTap: () {
                  if (formstate.currentState!.validate()) {
                    formstate.currentState!.save();
                    var CurentData =DateTime.now();
                    var FormatData=DateFormat("dd-mm-yyyy").format(CurentData);

                    var note = NoteModle(
                      title: title!,
                      subtitle: subtitle!,
                      date:FormatData,
                      color: Colors.lightBlue.value,
                    );

                    BlocProvider.of<AddNoteCubit>(context).Addnote(note);
                    BlocProvider.of<NotesCubite>(context).ReedNotes();
                  } else {
                    autovalidatemode = AutovalidateMode.always;
                  }
                  setState(() {});
                },

              );
            },
          ),
          SizedBox(height: 20),


        ],
      ),
    );
    throw UnimplementedError();
  }
}
