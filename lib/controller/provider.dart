import 'package:flutter/material.dart';

class PrividerSample extends ChangeNotifier{
  int total = 0;

  void increment(int a,int b){
    total = a+b;
    notifyListeners();
  }
  void decrement(int a, int b){
    total = a-b ;
    notifyListeners();
  }
}