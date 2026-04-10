import 'package:flutter/material.dart';
import 'package:islami/on_boarding/views/on_boarding_view.dart';
import 'package:islami/sebha_screen/main_tab.dart';

void main() {
  runApp(const IslamiApp());
}

class IslamiApp extends StatelessWidget {
  const IslamiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      home: const OnBoardingView(),
      routes: {
        Main.routeName: (_) => const Main(),
      },
    );
  }
}





