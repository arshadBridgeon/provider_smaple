import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_smaple/controller/provider.dart';
import 'package:provider_smaple/view/home.dart';

void main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => PrividerSample(),
      child: MaterialApp(
        home: HomePage(),
      ),
    );
  }
}