import 'package:flutter/material.dart';
import 'package:mvvm/app/my_app.dart';
import 'package:mvvm/infrastructure/dependency_injection.dart';

void main() {
  sl.initialize();
  runApp(const MyApp());
}
