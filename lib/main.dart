import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:islami/app.dart';
import 'package:islami/config/di/injection_container.dart';
import 'package:islami/config/localization/cubits/locale_cubit.dart';
import 'package:islami/core/services/azan_foreground_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  initAzanForegroundTaskOptions();

  await init();

  runApp(BlocProvider(create: (_) => LocaleCubit(), child: const IslamiApp()));
}
