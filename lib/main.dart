import 'package:flutter/material.dart';

void main() {
  runApp(const MyWidget());
}

class MyWidgetless extends StatelessWidget {
  const MyWidgetless({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp();
  }
}

class MyWidget extends StatefulWidget {
  const MyWidget({super.key});

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('AppBar'),
          backgroundColor: Colors.blueAccent,
        ),
        drawer: Drawer(
          child: ListView(
            children: [
              ListTile(
                leading: Icon(Icons.home),
                title: Text('Home'),
              ),
              ListTile(
                leading: Icon(Icons.person),
                title: Text('Person'),
              )
            ],
          ),
        ),
        body: Center(
          child: Container(
            child: Column(
              children: [
                Text('this is Column'),
                Row(
                  children: [
                    Column(
                      children: [
                      Center(
                      child: Text('this is Row', style: TextStyle(fontSize: 24, color: Colors.blue),)
                    )
                      ]
                    )
                  ],
                ),
                Row(
                  children: [
                    Center(
                      child: Text('this is Row', style: TextStyle(fontSize: 24, color: Colors.blue),)
                    )
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}








// class ProductListing extends StatelessWidget {
//   const ProductListing({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Scaffold(
//         appBar: AppBar(
//           title: const Text('ProductListing'),
//           backgroundColor: Colors.blue,
//           ),
//           body: Column(
//             children: [
//               Container(

//                 child: Center(
//                   child: Row(
//                     children: [
//                       Expanded(
//                         child: SizedBox(
//                           height: 100,
//                           child: ListView(
//                           children: [
//                            ListTile(
//                               leading: Container(
//                                 color: Colors.pink,
//                                 padding: EdgeInsets.all(10.0),
//                                 child: Text("iPhone",style: TextStyle(fontSize: 24,color: Colors.white))
//                              ),
//                             title:const Center(
//                                child: Text(''),
//                             ),
//                             subtitle: const Center(
//                               child: Text('lkjfsdjklsdfkljfsdakjlsdfkjlsdfkjlsfd'),
//                             ),
//                            )
//                            ],
//                           ),
//                         )
//                       )
                      
//                     ],
//                   )
//                 ),
//               ),
//             ],
//           ),
//       ),
//     );
//   }
// }

