
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext 

context) {
    return MaterialApp(
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => 

_HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController text1 = TextEditingController();
  TextEditingController text2 = TextEditingController();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("TextField"),
      ),
      body: Padding(
        padding: 

EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: text1,
              decoration: InputDecoration(
                hintText: "اكتب هنا",
              ),
            ),

            SizedBox(height: 20),

            TextField(
              controller: text2,
              decoration: InputDecoration(
                hintText: "هنا يظهر النص",
              ),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  text2.text = text1.text;
                });
              },

              child: Text("طباعة النص في الحقل الثاني"),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.push(

                  context,
                  MaterialPageRoute(
                    builder: (context) => SecondPage(
                      msg: text1.text,
                    ),
                  ),
                );
              },
              child: Text("الانتقال مع تمرير البيانات"),
            ),
          ],
        ),
      ),
    );
  }
}

class SecondPage extends StatelessWidget {
  final String msg;


  SecondPage({required this.msg});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("الصفحة الثانية"),

      ),
      body: Center(
        child: Text(
          "$msg :النص المرسل",
          style: TextStyle(fontSize: 25),
        ),
      ),
    );
  }
}
