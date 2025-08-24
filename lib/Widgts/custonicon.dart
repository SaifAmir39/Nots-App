import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:notesapp/Widgts/Custom%20text%20field.dart';
import 'package:notesapp/Modles/Note Modle.dart';
import '../viwes/Edit Note View.dart';

class Serchicon extends StatelessWidget {
  void Function()?onPressed;
  final IconData icon;
  Serchicon({required this.onPressed,required this.icon});


  @override
  Widget build(BuildContext context) {
    return Container(
      height: 45,
      width: 45,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.05),

        borderRadius: BorderRadius.circular(16),
      ),
      child: IconButton(onPressed: onPressed, icon:Icon(icon)),
    );
    throw UnimplementedError();
  }
}
