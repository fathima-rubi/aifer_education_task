import 'package:aifer_education_task/screens/picture_list_screen.dart';
import 'package:aifer_education_task/providers/picture_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => PictureProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: PictureListScreen(),
      ),
    );
  }
}
