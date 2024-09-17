import 'package:flutter/material.dart';

class DirectDebitProvider extends ChangeNotifier {
  int selectedIndex = -1;
  bool isIgnore = true;
  void onSelectedItem(int index) {
    selectedIndex = index;
    isIgnore = false;
    notifyListeners();
  }
}
