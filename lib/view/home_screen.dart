import 'dart:io';

import 'package:flutter/material.dart';
import 'package:library_new_project/model/book_model.dart';
import 'package:library_new_project/service/liberary_service.dart';
import 'package:library_new_project/view/add_screen.dart';
import 'package:library_new_project/view/detail_screen.dart';
import 'package:library_new_project/view/login_screen.dart' show LoginScreen;
import 'package:library_new_project/view/paichart.dart';
import 'package:library_new_project/view/profile_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

const List<String> bookCategories = ["Fiction", "Nonfiction", "Education"];

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final LiberaryService _liberaryService = LiberaryService();

  final List<String> category = ["All", ...bookCategories];
  int selectindex = 0;

  String? names;

  @override
  void initState() {
    super.initState();
    _getName();
  }

  Future<void> _getName() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      names = prefs.getString("Name") ?? "Guest";
    });
  }
  
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool("login", false);
    Navigator.pushReplacement(
      // ignore: use_build_context_synchronously
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  String getInitial(String? name) {
    if (name == null || name.isEmpty) return "";
    return name[0].toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: category.length,
      child: Scaffold(
        drawer: Drawer(
          backgroundColor: const Color(0xFF1E2A38),
          child: Column(
            children: [
              DrawerHeader(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF1E2A38), Color(0xFF314A67)],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: const Text(
                        "Welcome to Library",
                        style: TextStyle(color: Colors.white70, fontSize: 20),
                      ),
                    ),
                  ],
                ),
              ),

              ListTile(
                leading: const Icon(Icons.add, color: Color(0xFFC9A24D)),
                title: const Text(
                  "Add Screen",
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
               Navigator.push(context, MaterialPageRoute(builder: (context)=>AddScreen()));

                },
              ),

              ListTile(
                leading: const Icon(Icons.person, color: Color(0xFFC9A24D)),
                title: const Text(
                  "Profile",
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>ProfileScreen()));
                },
              ),

              ListTile(
                leading: const Icon(Icons.pie_chart, color: Color(0xFFC9A24D)),
                title: const Text(
                  "Statistics",
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                 Navigator.push(context, MaterialPageRoute(builder: (context)=>Paichart()));

                },
              ),

              ListTile(
                leading: const Icon(Icons.logout, color: Colors.red),
                title: const Text(
                  "Logout",
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  logout();
                },
              ),
            ],
          ),
        ),

        backgroundColor: const Color(0xFF1E2A38),
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(200),
          child: AppBar(
            backgroundColor: const Color(0xFF1E2A38),
            actions: [
              CircleAvatar(
                radius: 23,
                backgroundColor: Colors.white,
                child: Text(
                  getInitial(names),
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Color(0xFFC9A24D),
                  ),
                ),
              ),
              const SizedBox(width: 20),
            ],
            flexibleSpace: Padding(
              padding: const EdgeInsets.only(left: 40, top: 110),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Hello ${names ?? ""}!",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFC9A24D),
                      fontSize: 30,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Sometimes all it takes is one page to spark a new idea or calm a busy mind.",
                    style: TextStyle(color: Color(0xFFC9A24D)),
                  ),
                ],
              ),
            ),
          ),
        ),

        body: Column(
          children: [
            const SizedBox(height: 20),
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  color: Color(0xFFE0E0E0),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(50),
                    topRight: Radius.circular(50),
                  ),
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 10),
                    TabBar(
                      indicatorSize: TabBarIndicatorSize.tab,
                      isScrollable: true,
                      labelPadding: const EdgeInsets.symmetric(horizontal: 20),
                      indicator: const BoxDecoration(
                        color: Color(0xFFC9A24D),
                        borderRadius: BorderRadius.all(Radius.circular(100)),
                      ),
                      dividerColor: Colors.transparent,
                      labelColor: Colors.white,
                      unselectedLabelColor: const Color(0xFF6B6B6B),
                      tabs: category.map((e) => Tab(text: e)).toList(),
                    ),
                    Expanded(
                      child: TabBarView(
                        children: category.map((selectedCategory) {
                          return ValueListenableBuilder<List<BookModel>>(
                            valueListenable: _liberaryService.itemNotifier,
                            builder: (context, books, _) {
                              final filteredBooks =
                                  selectedCategory == "All"
                                  ? books
                                  : books
                                        .where(
                                          (b) => b.catogary == selectedCategory,
                                        )
                                        .toList();

                              if (filteredBooks.isEmpty) {
                                return const Center(
                                  child: Text("No books found"),
                                );
                              }

                              return GridView.builder(
                                padding: const EdgeInsets.all(16),
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 2,
                                      mainAxisSpacing: 16,
                                      crossAxisSpacing: 16,
                                      childAspectRatio: 0.7,
                                    ),
                                itemCount: filteredBooks.length,
                                itemBuilder: (context, index) {
                                  final book = filteredBooks[index];
                                  return GestureDetector(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) =>
                                              DetailScreen(book: book),
                                        ),
                                      );
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: Colors.red,
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: Column(
                                        children: [
                                          Expanded(
                                            child: Container(
                                              decoration: BoxDecoration(
                                                image: DecorationImage(
                                                  image: FileImage(
                                                    File(book.imagepath),
                                                  ),
                                                  fit: BoxFit.cover,
                                                ),
                                                borderRadius:
                                                    const BorderRadius.vertical(
                                                      top: Radius.circular(16),
                                                    ),
                                              ),
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.all(8),
                                            child: Text(
                                              book.titile,
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                              style: const TextStyle(
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold,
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
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
