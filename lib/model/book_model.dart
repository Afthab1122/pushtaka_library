import 'package:hive/hive.dart';
part 'book_model.g.dart';
@HiveType(typeId: 3)
class BookModel {
  @HiveField(0)
  String id;
  @HiveField(1)
  String titile;
  @HiveField(2)
  String authorname;
  @HiveField(3)
  String catogary;
  @HiveField(4)
  String discription;
  @HiveField(5)
  String imagepath;
  BookModel({
    required this.id,
    required this.titile,
    required this.authorname,
    required this.catogary,
    required this.discription,
    required this.imagepath,
  });
}
