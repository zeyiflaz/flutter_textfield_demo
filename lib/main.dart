import 'package:flutter/material.dart';
import 'package:flutter_application_3/text_field_kullanimi.dart';
import 'package:flutter_application_3/text_form_field_kullanimi.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(centerTitle: true, title: Text('Flutter Input Fields')),
        body: Column(
          children: [
            Divider(color: Colors.black),
            Expanded(child: TextFormFieldKullanimi()),
          ],
        ),
      ),
    );
  }
}
