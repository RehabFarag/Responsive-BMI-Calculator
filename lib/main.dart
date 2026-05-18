import 'package:bmi/features/input/cubit/inputscreen_cubit.dart';
import 'package:bmi/features/input/input_screen.dart';
import 'package:bmi/features/result/result_screen.dart';
import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  runApp(DevicePreview(builder: (context) => MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 800),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          useInheritedMediaQuery: true,
          locale: DevicePreview.locale(context),
          builder: DevicePreview.appBuilder,
          home: BlocProvider(
            create: (context) => InputscreenCubit(),
            child: InputScreen(),
          ),
          routes: {
            'input': (context) => InputScreen(),
            'result': (context) => ResultScreen(),
          },
        );
      },
    );
  }
}
