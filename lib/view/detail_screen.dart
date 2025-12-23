import 'dart:io';

import 'package:flutter/material.dart';
import 'package:library_new_project/model/book_model.dart';

class DetailScreen extends StatefulWidget { 
  final BookModel book;
  const DetailScreen({super.key,required this.book});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  
  void showeditdailog(){
  showDialog(
    context: context, builder: (context) {
      return AlertDialog(
        title: Text("Edict Book"),
        scrollable: true,
        content: Column(
          children: [
            
          ],
        ),
      );
    },);
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor:  const Color(0xFF1E2A38),
        title: Center(child: Text(widget.book.titile,style: TextStyle(color: const Color(0xFFC9A24D),fontSize: 23),)),),
        body: Column(
          
          children: [
            SizedBox(height: 20,),
            Center(
              child: Container(
                width: 280,
                height: 280,
                decoration: BoxDecoration(
                  color: Colors.green.shade100,
                  shape: BoxShape.circle,
                ),
                child: widget.book.imagepath.isNotEmpty
                    ? ClipOval(
                        child: Image.file(
                          File(widget.book.imagepath),
                          fit: BoxFit.cover,
                        ),
                      )
                    : Icon(Icons.book, size: 120),
              ),
            ),
            SizedBox(height: 10,),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 25),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                     widget.book.titile,
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(width: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Icon(Icons.star, color: Colors.amber, size: 22),
                      Text("4.9", style: TextStyle(fontSize: 18)),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 25, vertical: 5),
              child: Text(
                "By: ${widget.book.authorname}",
                style: TextStyle(fontSize: 18, color: Colors.black54),
              ),
            ),
            SizedBox(height: 20,),
            Row(
              children: [
                SizedBox(width: 30,),
                Text("About book",style: TextStyle(color: Colors.amber,fontSize: 25),),
              ],
            
            ),
            SizedBox(height: 20,),
            Text(widget.book.discription)
          ],
        ),
    );
  }
}