import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {

  final TextEditingController inputController = TextEditingController();
  final TextEditingController outputController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return  Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextField(
              controller: inputController,
              decoration: InputDecoration(
                labelText: 'الحقل الأول',
                border: OutlineInputBorder(),
              ),
          ),
          SizedBox(height: 20),
          TextField(
              controller: outputController,
              decoration: InputDecoration(
                labelText: 'الحقل الثاني',
                border: OutlineInputBorder(),
              ),
          ),
          SizedBox(height: 20),
          ElevatedButton(
              onPressed: () {
                setState(() {
                  outputController.text = inputController.text;
                });
              },
              child: Text('طباعة القيمة'),
          ),
        ],
      ),
    );
  }
}