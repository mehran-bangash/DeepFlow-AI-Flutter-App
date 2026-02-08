import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'views/splash_screen.dart'; // Ensure this points to your splash file

void main() {
  runApp(const ProviderScope(child: DeepFlowApp()));
}

class DeepFlowApp extends StatelessWidget {
  const DeepFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveSizer(
      builder: (context, orientation, screenType) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData.dark().copyWith(
            scaffoldBackgroundColor: Colors.black,
          ),
          // App starts here
          home: const SplashScreen(),
        );
      },
    );
  }
}