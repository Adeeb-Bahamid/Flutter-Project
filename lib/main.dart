import 'package:flutter/material.dart';

void main() {
  runApp(const Myprofile());
}

class Myprofile extends StatelessWidget {
  const Myprofile({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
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
                  SizedBox(height: 10,),
                  CircleAvatar(
                    radius: 50,
                    backgroundImage: Image.asset('images/profile.jpg').image,
                  ),
                  Divider(),
                  Text('أديب شوقي باحميد'),
                  Divider(),
                  Text('Devloper'),
                  Divider(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Email: '),
                      Text('adeeb@gmail.com')
                    ],
                  ),
                  Divider(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Phone: '),
                      Text('778568555')
                    ],
                  ),
                  Divider(),
                  Column(
                    children: [
                      Text('Skils'),
                    ],
                  )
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