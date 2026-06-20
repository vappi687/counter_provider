import 'package:counter_provider/countcontroller.dart';
import 'package:counter_provider/counter.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => Countcontroller(),
      child: MaterialApp(debugShowCheckedModeBanner: false, home: Counter()),
    ),
  );
}
