import 'package:flutter/material.dart';
import 'package:untitled2/pages/chatpage.dart';
import 'package:untitled2/pages/postpage.dart';
import 'package:untitled2/pages/profilepage.dart';

import 'chats.dart';
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
  
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 1;
  final List<Widget> pages = [

    ProfilePage(),
    PostPage(),
    UsersPage(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(onTap:(index){setState(() {
        _currentIndex = index;
      });
        
      } ,currentIndex: _currentIndex,
        items: const [ BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: "Profile",
        ),
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.message),
            label: "Chat",
          ),
        ],
      ),
      
      
    );
  }
}
