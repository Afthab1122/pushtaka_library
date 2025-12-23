
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:library_new_project/model/book_model.dart';
import 'package:library_new_project/service/liberary_service.dart';

const List<String> bookCategories = ["Fiction", "Nonfiction", "Education"];

class AddScreen extends StatefulWidget {
  const AddScreen({super.key});

  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  final TextEditingController _tittile = TextEditingController();
  final _authorname = TextEditingController();
  final _description = TextEditingController();

  final LiberaryService _liberaryService = LiberaryService();
  final ImagePicker _picker = ImagePicker();

  String selectcatagory = bookCategories.first;
  XFile? pickedImage;

  Future<void> imagepiker(StateSetter setDialogState) async {
    final XFile? picked = await _picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setDialogState(() {
        pickedImage = picked;
      });
    }
  }

  @override
  void initState() {
  
    super.initState();
  }
 Future <void> showeditdailog(BookModel book,int index)async{
     _tittile.text=book.titile;
     _authorname.text=book.authorname;
     _description.text=book.discription;
    showDialog(
      context: context, builder: (context){
 return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text("Edit book"),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Cancel"),
                ),
                TextButton(
                  onPressed: () {
                    final addbook = BookModel(
                      id: DateTime.now().toString(),
                      titile: _tittile.text,
                      authorname: _authorname.text,
                      catogary: selectcatagory,
                      discription: _description.text,
                      imagepath: pickedImage?.path ?? "",
                    );

                    _liberaryService.updatebook(index, addbook);
                    Navigator.pop(context);
                  },
                  child: const Text("Update"),
                ),
              ],
              content: SizedBox(
                width: 400,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: _tittile,
                      decoration: const InputDecoration(labelText: "Title"),
                    ),
                    const SizedBox(height: 10),

                    TextField(
                      controller: _authorname,
                      decoration: const InputDecoration(labelText: "Author"),
                    ),
                    const SizedBox(height: 10),

                    DropdownButtonFormField<String>(
                      value: selectcatagory,
                      items: bookCategories.map((e) {
                        return DropdownMenuItem(value: e, child: Text(e));
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          selectcatagory = value!;
                        });
                      },
                      decoration: const InputDecoration(labelText: "Category"),
                    ),

                    const SizedBox(height: 10),

                    TextField(
                      controller: _description,
                      maxLines: 4,
                      decoration: const InputDecoration(
                        labelText: "Description",
                        border: OutlineInputBorder(),
                      ),
                    ),
                    SizedBox(height: 20),
                    GestureDetector(
                      onTap: () => imagepiker(setDialogState),
                      child: Container(
                        height: 160,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Colors.grey.shade300,
                        ),
                        child: pickedImage == null
                            ? const Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.add_a_photo, size: 40),
                                  SizedBox(height: 8),
                                  Text("Tap to add image"),
                                ],
                              )
                            : ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.file(
                                  File(pickedImage!.path),
                                  fit: BoxFit.cover,
                                ),
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      });
  }

  void showadddailog() {
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text("Add book"),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Cancel"),
                ),
                TextButton(
                  onPressed: () {
                    final addbook = BookModel(
                      id: DateTime.now().toString(),
                      titile: _tittile.text,
                      authorname: _authorname.text,
                      catogary: selectcatagory,
                      discription: _description.text,
                      imagepath: pickedImage?.path ?? "",
                    );

                    _liberaryService.addbook(addbook);
                    Navigator.pop(context);
                  },
                  child: const Text("Add"),
                ),
              ],
              content: SizedBox(
                width: 400,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: _tittile,
                      decoration: const InputDecoration(labelText: "Title"),
                    ),
                    const SizedBox(height: 10),

                    TextField(
                      controller: _authorname,
                      decoration: const InputDecoration(labelText: "Author"),
                    ),
                    const SizedBox(height: 10),

                    DropdownButtonFormField<String>(
                      value: selectcatagory,
                      items: bookCategories.map((e) {
                        return DropdownMenuItem(value: e, child: Text(e));
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          selectcatagory = value!;
                        });
                      },
                      decoration: const InputDecoration(labelText: "Category"),
                    ),

                    const SizedBox(height: 10),

                    TextField(
                      controller: _description,
                      maxLines: 4,
                      decoration: const InputDecoration(
                        labelText: "Description",
                        border: OutlineInputBorder(),
                      ),
                    ),
                    SizedBox(height: 20),
                    GestureDetector(
                      onTap: () => imagepiker(setDialogState),
                      child: Container(
                        height: 160,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Colors.grey.shade300,
                        ),
                        child: pickedImage == null
                            ? const Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.add_a_photo, size: 40),
                                  SizedBox(height: 8),
                                  Text("Tap to add image"),
                                ],
                              )
                            : ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.file(
                                  File(pickedImage!.path),
                                  fit: BoxFit.cover,
                                ),
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE0E0E0),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFC9A24D),
        onPressed: showadddailog,
        child: const Icon(Icons.add),
      ),
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(100),
        child: AppBar(
          backgroundColor: const Color(0xFF1E2A38),
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Add your",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.italic,
                  color: Color(0xFFC9A24D),
                ),
              ),
              Row(
                children: [
                  SizedBox(width: 50),
                  Text(
                    "Favorate book",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      fontStyle: FontStyle.italic,
                      color: Color(0xFFC9A24D),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      body: ValueListenableBuilder<List<BookModel>>(
        valueListenable:_liberaryService.itemNotifier , builder: (context, books, _) {
          if(books.isEmpty){
   return Center(child: Text("No books added"),);
          }
          return ListView.builder(
            itemCount: books.length,
            itemBuilder:(context, index) {
            final book=books[index];
            return Padding(
              padding: EdgeInsets.all(10),
            child: Card(
                 elevation: 8,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(30),
                  ),
              child: ListTile(
              title: Text(book.titile),
              subtitle: Row(
                children: [
                  Text(book.authorname),
                  Text(book.catogary)
                ],
                
              ),
              leading: Icon(Icons.book,color:Colors.red ,),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  
                  IconButton(onPressed: (){
                  showDialog(context: context, builder: (context) {
                    return AlertDialog(
                      backgroundColor: const Color(0xFF1E2A38),
                      content: Container(
                        height: 80,
                        decoration: BoxDecoration(color:const Color(0xFF1E2A38), ),
                        child: Column(
                          children: [
                            Text("Are you sure",style: TextStyle(color:Color(0xFFC9A24D),fontSize: 20 ),),
                            TextButton(onPressed: (){
                              _liberaryService.deletebook(index);
                              Navigator.pop(context);
                            }, child: Text("Delete",style: TextStyle(color:Colors.red, ),))
                          ],
                        ),
                      ),
                    );
                  },);
                  }, icon: Icon(Icons.delete,color: Colors.red,)),
                  IconButton(onPressed: (){
                     showeditdailog(book, index);
                  }, icon: Icon(Icons.edit,color:Color(0xFFC9A24D), )),
                ],
              ),
              ),
            ),);
            }, );
        },),
      
    );
  }
}
