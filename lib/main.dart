import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:viom/app.dart';
import 'package:viom/core/bloc/app_bloc_observer.dart';
import 'package:viom/core/di/service_locator.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  Bloc.observer = const AppBlocObserver();
  await initServiceLocator();

  runApp(const ViomApp());
}
