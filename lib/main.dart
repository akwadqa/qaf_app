import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:qaf/dependency_injection.dart';
import 'package:qaf/presentation/bloc/app_observer.dart';
import 'package:qaf/presentation/views/app.dart';

void main() {
  setup();
  BlocOverrides.runZoned(() => runApp(App()), blocObserver: AppObserver());
}
