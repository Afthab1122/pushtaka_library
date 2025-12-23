import 'package:flutter/material.dart';

class FieldCustum extends StatelessWidget {

  final TextEditingController? controller;
  final String? label;
  final String? hint;

  const FieldCustum({
    super.key,
    required this.controller,
    required this.hint,
    required this.label
    });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: TextField(
         
        controller: controller,
        style: TextStyle(color: Colors.white),
        decoration: InputDecoration(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
          
           hintText: hint,
           hintStyle: TextStyle(color: Colors.white,),
           labelText: label,
           labelStyle: TextStyle(color: Colors.white)
        ),
      ),
    );
  }
}