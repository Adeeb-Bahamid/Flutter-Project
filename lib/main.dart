import 'package:flutter/material.dart';

void main() {
  runApp(const Myprofile());
}

class Myprofile extends StatelessWidget {
  const Myprofile({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.blueGrey,
        appBar: AppBar(
          title: const Text('CV',style: TextStyle(color: Colors.white),),
          backgroundColor: const Color.fromARGB(255, 2, 130, 235),
        ),
        body: Column(
          children: [
            Container(
              width: double.infinity,
              color: Colors.blueGrey,
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundImage: Image.asset('images/profile.jpg').image,
                  ),
                  Divider(),
                  Text('أديب شوقي باحميد',style: TextStyle(fontSize: 16,color: Colors.white),),
                  Divider(),
                  Text('Developer',style: TextStyle(fontSize: 16,color: Colors.white),),
                  Divider(),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Email: ',style: TextStyle(fontSize: 16,color: Colors.white,fontWeight: FontWeight.bold),),
                      Text('adeebbhamid@gmail.com',style: TextStyle(fontSize: 16,color: Colors.white),)
                    ],
                  ),
                  Divider(),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Phone: ',style: TextStyle(fontSize: 16,color: Colors.white,fontWeight: FontWeight.bold),),
                      Text('781227480',style: TextStyle(fontSize: 16,color: Colors.white),)
                    ],
                  ),
                  Divider(),
                  const Column(
                    children: [
                      Text('Skils',style: TextStyle(fontSize: 18,color: Colors.white,fontWeight: FontWeight.bold),),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                                  Text('1.مهارات البرمجة',style: TextStyle(fontSize: 16,color: Colors.white,fontWeight: FontWeight.bold),),
                                  Text('•.C++',style: TextStyle(fontSize: 14,color: Colors.white),),
                                  Text('•.Java',style: TextStyle(fontSize: 14,color: Colors.white),),
                                  Text('•.Dart/Flutter',style: TextStyle(fontSize: 14,color: Colors.white),),
                                  Text('•.SQL',style: TextStyle(fontSize: 14,color: Colors.white),)
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                                  Text('2.مهارات أخرى',style: TextStyle(fontSize: 16,color: Colors.white,fontWeight: FontWeight.bold),),
                                  Text('•.حل المشكلات',style: TextStyle(fontSize: 14,color: Colors.white),),
                                  Text('•.Git and GitHub',style: TextStyle(fontSize: 14,color: Colors.white),),
                                  Text('•.Photoshop',style: TextStyle(fontSize: 14,color: Colors.white),),
                            ],
                          )
                        ],
                      )
                    ],
                  ),
                  Divider(),
                  const Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                                  Text('Education',style: TextStyle(fontSize: 18,color: Colors.white,fontWeight: FontWeight.bold),),
                                  Text('بكالوريوس علوم حاسوب',style: TextStyle(fontSize: 14,color: Colors.white),),
                                  Text('جامعة سيئون',style: TextStyle(fontSize: 14,color: Colors.white),),
                                  Text('(من 2023/2024 الى الان)',style: TextStyle(fontSize: 14,color: Colors.white),),
                                  Text('التخصص: علوم حاسوب',style: TextStyle(fontSize: 14,color: Colors.white),),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                                  Text('Work Experience',style: TextStyle(fontSize: 18,color: Colors.white,fontWeight: FontWeight.bold),),
                                  Text('مشروع ادارة مهام يومية بلغة جافا',style: TextStyle(fontSize: 14,color: Colors.white),),
                                  Text('قاعدة بيانات لشركة افتراضية',style: TextStyle(fontSize: 14,color: Colors.white),),
                                  Text('تصميم موقع ويب لمكتبة',style: TextStyle(fontSize: 14,color: Colors.white),),
                            ],
                          )
                        ],
                      )
                      
                    ],
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}











// class TodoApp extends StatefulWidget {
//   @override
//   _TodoAppState createState() => _TodoAppState();
// }

// class _TodoAppState extends State<TodoApp> {
//   final List<String> _todos = [] ;

//   void _addTodoItem(String task) {
//     if(task.isNotEmpty){
//       setState(() {
//         _todos.add(task);
//       });
//     }
//   }

//   void _removeTodoItem(int index){
//     setState(() {
//       _todos.removeAt(index);
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Scaffold(
//         appBar: AppBar(
//           title: Text('Simple To-Do App'),
//         ),
//         body: Column(
//           children: <Widget>[
//             TextField(
//               onSubmitted: _addTodoItem,
//               decoration: InputDecoration(
//                   labelText: 'Enter a new task'
//               ),
//             ),
//             Expanded(
//                 child: ListView.builder(
//                   itemCount: _todos.length,
//                   itemBuilder: (context, index){
//                     return ListTile(
//                       title: Text(_todos[index]),
//                       trailing: IconButton(
//                           onPressed: () => _removeTodoItem(index),
//                           icon: const Icon(Icons.delete)),
//                     );
//                   } ,
//                 )
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }