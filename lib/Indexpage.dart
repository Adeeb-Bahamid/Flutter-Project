import 'Accountpage.dart';
import 'Homepage.dart';
import 'Settingpage.dart';
import 'package:flutter/material.dart';
import 'Searchpage.dart';

class Indexpage extends StatefulWidget {
  const Indexpage({super.key});

  @override
  State<Indexpage> createState() => _IndexpageState();
}

class _IndexpageState extends State<Indexpage> {
  int _bottomNavbar=0;
  List<Widget>_pages=[
    Homepage(),
    Searchpage(),
    Settingpage(),
    Accountpage(),
  ];
  String _gettitle(int index){
    switch (index){
      case 0:
        return 'Home';
      case 1:
        return 'Search';
      case 2:
        return 'Settings';
      case 3:
        return 'Account';
      default :
        return 'data';
    }
  }
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(title: Text(_gettitle(_bottomNavbar), style:TextStyle(color: Colors.white) ,),
        backgroundColor: Colors.deepPurple,

      ),
      body: IndexedStack(
        index: _bottomNavbar,
        children:_pages ,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _bottomNavbar,
        onTap: (index){
          setState(() {
            _bottomNavbar=index;
          });
        },
        unselectedItemColor: Colors.blueGrey,
        selectedItemColor: Colors.blueAccent,
        items: [
          BottomNavigationBarItem(label: 'Home', icon: Icon(Icons.home)),
          BottomNavigationBarItem(label: 'Search', icon: Icon(Icons.search)),
          BottomNavigationBarItem(label: 'Settings', icon: Icon(Icons.settings)),
          BottomNavigationBarItem(label: 'Account', icon: Icon(Icons.account_box)),
        ],
      ),
    );
  }
}
