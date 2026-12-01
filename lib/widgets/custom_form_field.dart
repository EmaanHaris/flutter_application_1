import 'package:flutter/material.dart';

class CustomFormField extends StatelessWidget{
  final bool obscureText;
  final String hintText;
  final String? Function(String?)? validator; //passing a function in contructor parameter which returns a string 
  final Function(String?) onSaved;
  //TextEditingController? textController;
 CustomFormField({super.key,this.obscureText=false,required this.hintText,this.validator,required this.onSaved});


  @override
  Widget build(BuildContext context){
    return Padding(
      padding: EdgeInsetsGeometry.all(8),
      child: TextFormField(
        //controller: textController,
        obscureText: obscureText,
        decoration: InputDecoration(hintText: hintText,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.blueAccent, width: 1.5),
        ), ),
        validator:validator,
        onSaved: onSaved,
      ),
      );

  }
}