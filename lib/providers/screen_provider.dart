
import 'package:flutter/material.dart';

class ScreenProvider extends ChangeNotifier {
  

  ScreenProvider(){
    print("ScreenProvider initialized");
  }

  int _currentIndex = 2; 

  int get currentIndex => _currentIndex;

  void setCurrentIndex(int index) {
    _currentIndex = index;
    notifyListeners();
  } 
}