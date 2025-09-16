import 'package:flutter/material.dart';

class DirectDebitProvider extends ChangeNotifier {
  int selectedIndex = -1;
  int accountId = 0;
  bool isIgnore = true;
  void onSelectedItem(int index, int bankAcc) {
    selectedIndex = index;
    accountId = bankAcc;
    isIgnore = false;
    notifyListeners();
  }
}
