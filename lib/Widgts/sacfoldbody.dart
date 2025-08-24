import 'package:flutter/cupertino.dart';
import 'package:notesapp/Modles/Note%20Modle.dart';
import 'package:notesapp/Widgts/CoustomAppbar.dart';
import 'package:notesapp/Widgts/custonicon.dart';
import 'package:notesapp/Widgts/Coustomiteam.dart';
import 'package:flutter/material.dart';

import 'Listviwewidgt.dart';
import '../viwes/Edit Note View.dart';
import 'EditNoteviewbody.dart';

class Sacfoldbody extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22),
      child: Column(
        children: [

          SizedBox(height: 50),
          CoustomAppbar(Title: "Note",icon: Icons.search_outlined,onPressed:(){

          } ),
          SizedBox(height: 30),

          Expanded(child: listviwewidgt()),
        ],
      ),
    );
    throw UnimplementedError();
  }
}
