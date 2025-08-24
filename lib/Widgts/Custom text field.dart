import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:notesapp/main.dart';

class Customtextfield extends StatelessWidget {
  Customtextfield({required this.Hint, required this.maxlins, this.onSaved,this.onChanged});
  final String Hint;
  final int maxlins;
  void Function(String?)? onSaved;
  void Function(String)? onChanged;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onSaved: onSaved,
      onChanged:onChanged ,
      validator: (value) {
        if (value?.isEmpty ?? true) {
          return "Field is required";
        } else {
          return null;
        }
      },

      cursorColor: Color(0xff62FDC7),
      maxLines: maxlins,
      decoration: InputDecoration(
        border:BulidBorder(Color(0xff62FDC7)),
        hintText: Hint,

        hintStyle: TextStyle(color: Colors.white),
        enabledBorder: BulidBorder(Colors.white),
        focusedBorder: BulidBorder(Color(0xff62FDC7)),
        errorBorder: BulidBorder(Colors.red),
        disabledBorder:BulidBorder(Color(0xff62FDC7)),

      ),
    );

    throw UnimplementedError();
  }

  OutlineInputBorder BulidBorder([color]) {
    return OutlineInputBorder(
      borderSide: BorderSide(color: color),
      borderRadius: BorderRadius.circular(8),
    );
  }
}
