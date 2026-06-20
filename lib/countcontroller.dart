

import 'package:counter_provider/countmodel.dart';
import 'package:flutter/material.dart';

class Countcontroller extends ChangeNotifier{
final Countmodel _c = Countmodel(count: 0);  Countmodel get c =>_c;
  void increment(){
    _c.count++;
    notifyListeners();
  }
  void decrement()
{
  _c.count--;
  notifyListeners();
}
void reset()
{
  _c.count=0;
  notifyListeners();
}
}

