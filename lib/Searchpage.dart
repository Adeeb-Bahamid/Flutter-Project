
import 'package:flutter/material.dart';


class Searchpage extends StatelessWidget {
  const Searchpage({super.key});

  @override
  Widget build(BuildContext context) {
    return  ListView.builder(
      itemCount: 5,
      itemBuilder: (context, index) {
        return ListTile(
          title: Text('العنصر رقم ${index + 1}'),
          subtitle: Text('تفاصيل العنصر ${index + 1}'),
          leading: Icon(Icons.search),
        );
      },
    );
  }
}
