
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../model/book_model.dart';

class LiberaryService {
  LiberaryService._internal() {
    _box = Hive.box<BookModel>('books'); 
    loadBooks();
  }

  static final LiberaryService _instance = LiberaryService._internal();
  factory LiberaryService() => _instance;

  late Box<BookModel> _box;

  ValueNotifier<List<BookModel>> itemNotifier = ValueNotifier<List<BookModel>>([]);

  void loadBooks() {
    itemNotifier.value = _box.values.toList();
  }

  void addbook(BookModel book) {
    _box.add(book);
    loadBooks();
  }

  void deletebook(int index) {
    _box.deleteAt(index);
    loadBooks();
  }
  void updatebook(int index,BookModel book){
    _box.putAt(index, book);
    loadBooks(); 
  }
  int getValues(String category) {
    return _box.values.where((e) => e.catogary == category).length;
  }
}
