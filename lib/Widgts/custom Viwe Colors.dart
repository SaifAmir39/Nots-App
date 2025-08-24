import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notesapp/AddNotecubit/Add%20Notes.dart';

import 'custom color iteam.dart';
import 'package:bloc/bloc.dart';
class CustomcolorsListviwe extends StatefulWidget{


  @override
  State<CustomcolorsListviwe> createState() => _CustomcolorsListviweState();
}

class _CustomcolorsListviweState extends State<CustomcolorsListviwe> {
  int currnetindex = 0;
  List<Color> Colorsiteams=[
    Color(0xff74B3CE),
    Color(0xff508991),
    Color(0xff172A3A),
    Color(0xff004346),
    Color(0xff09BC8A),

  ];
  @override
  Widget build(BuildContext context) {

  return ListView.builder(
          itemCount:Colorsiteams.length ,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context,index){
            return Padding(padding: EdgeInsets.symmetric(horizontal:  6),
              child:GestureDetector(
                onTap: (){

                  currnetindex =index;
                  BlocProvider.of<AddNoteCubit>(context).color=Colorsiteams[index];

                  setState(() {


                  });
                },
                child:Coloriteam(isActive:currnetindex ==index,coloritam:Colorsiteams[index],),
              ),


            );




          });


    throw UnimplementedError();
  }
}