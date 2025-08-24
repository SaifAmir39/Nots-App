import 'package:flutter/material.dart';
class Coloriteam extends StatelessWidget{
 final bool isActive ;
 final Color coloritam;
  Coloriteam({required this.isActive,required this.coloritam});

  @override
  Widget build(BuildContext context) {

   return isActive ?CircleAvatar(
       backgroundColor:Colors.white,
       radius: 38,
       child:CircleAvatar(
         radius:  34,
         backgroundColor: coloritam,
       ),
    ): CircleAvatar(
     radius:  38,
     backgroundColor: coloritam,
   );

    throw UnimplementedError();
  }
}