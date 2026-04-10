import 'package:flutter/material.dart';
import 'package:islami/utils/app_colors.dart';

class SebhaScreen extends StatelessWidget {
  const SebhaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Stack(
          children: [
            Image.asset(
              'assets/images/sebha_bg.png',
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
            Container(
              width: double.infinity,
              height: double.infinity,
              color: Colors.black.withOpacity(0.8), // غيّر النسبة
            ),
            Column(
              children: [
                const SizedBox(height: 12,),
                Image.asset('assets/images/Group 31.png',color: AppColors.gold.withOpacity(0.2),),
                const Text(
                  'سَبِّحِ اسْمَ رَبِّكَ الأعْلَى ',
                  style: TextStyle(
                      color: AppColors.white,
                      fontSize: 37,
                      fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 18,),
                const TasbeehWidget(),
              ],
            )
          ],
        ),
      ),
    );
  }
}
class TasbeehWidget extends StatefulWidget {
  const TasbeehWidget({super.key});

  @override
  State<TasbeehWidget> createState() => _TasbeehWidgetState();
}

class _TasbeehWidgetState extends State<TasbeehWidget> {
  int count = 0;

  void increment() {
    setState(() {
      count++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: increment,
      child: Stack(
        alignment: Alignment.center,
        children: [

          Image.asset(
            'assets/images/SebhaBody 1.png',
            width: 350,
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'سبحان الله',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 35,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '$count',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}