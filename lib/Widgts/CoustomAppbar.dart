import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:notesapp/Modles/Note%20Modle.dart';
import 'package:notesapp/Widgts/custonicon.dart';
import 'custonicon.dart';

class CoustomAppbar extends StatelessWidget {
  void Function()?onPressed;
  final String Title;
  final IconData icon;

  CoustomAppbar({required this.Title,required this.icon,required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Row(
      children:[

        Text(
          Title,
          style: TextStyle(fontSize: 35, fontWeight: FontWeight.w500),
        ),
        Spacer(flex: 2),
        Serchicon(onPressed:onPressed,icon:icon ),
      ],
    );
    throw UnimplementedError();
  }
}
