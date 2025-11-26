import 'package:flutter/material.dart';

class Settingpage extends StatelessWidget {
  const Settingpage({super.key});

  @override
  Widget build(BuildContext context) {
    return  Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.settings,size: 30,color: Colors.deepPurple,),
          SizedBox(height: 20,),
          Text('Settings',style: TextStyle(fontSize: 24,color: Colors.deepPurple),)
        ],
      ),
    );
  }
}
