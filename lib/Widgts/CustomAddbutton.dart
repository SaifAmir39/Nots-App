import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomAddbutton extends StatelessWidget {
  void Function()? onTap;
  CustomAddbutton({this.onTap,this.isloading=false});
  bool isloading;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,

      child: Container(
        height: 55,
        width: MediaQuery.sizeOf(context).width,

        decoration: BoxDecoration(
          color: Color(0xff62FDC7),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child:isloading ?CircularProgressIndicator(color: Colors.black,): Text(
            "Add",
            style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold,color: Colors.black),
          ),
        ),
      ),
    );
    throw UnimplementedError();
  }
}
