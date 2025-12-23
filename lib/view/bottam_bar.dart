import 'package:flutter/material.dart';
import 'package:library_new_project/view/add_screen.dart';
import 'package:library_new_project/view/home_screen.dart';
import 'package:library_new_project/view/paichart.dart';
import 'package:library_new_project/view/profile_screen.dart';

class Bottambar extends StatefulWidget {
  const Bottambar({super.key});

  @override
  State<Bottambar> createState() => _BottambarState();
}

class _BottambarState extends State<Bottambar> { 
    int selectscreen=0;
    List<Widget>pages=[
        HomeScreen(),
        AddScreen(),
        Paichart(),
        ProfileScreen()
    ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:    Color(0xFFE0E0E0),
      
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.all(8.0),
          child:ClipRRect(
            
            borderRadius: BorderRadius.circular(40),
            child: BottomNavigationBar(
                type: BottomNavigationBarType.fixed,
                currentIndex:selectscreen ,
                
                elevation: 10,
                backgroundColor: Colors.transparent, 
                selectedItemColor: Colors.red,
                unselectedItemColor: Colors.black,
                selectedFontSize: 12,
                unselectedFontSize: 12,
                unselectedIconTheme: IconThemeData(
                    size: 35,
                    color: Color(0xFF6B6B6B)
                ),
                 selectedIconTheme: IconThemeData(
                    size: 35,
                    color:  Color(0xFFC9A24D)
                ),
                
                selectedLabelStyle: TextStyle(height: 1.5),
                unselectedLabelStyle: TextStyle(height: 1.4),
                
                onTap: (int index) {
                  setState(() {
                    selectscreen=index;
                  });
                },
                items: [
                    BottomNavigationBarItem(icon: Icon(Icons.home_filled),label: "Home"),
                    BottomNavigationBarItem(icon: Icon(Icons.add),label: "add"),
                    BottomNavigationBarItem(icon: Icon(Icons.show_chart),label: "Paichart"),
                    BottomNavigationBarItem(icon: Icon(Icons.person_3_outlined),label: "Profile")
            
                ]),
          ),
        ),
            body: IndexedStack(
  index: selectscreen,
  children: pages
), 
            
    );
  }
}