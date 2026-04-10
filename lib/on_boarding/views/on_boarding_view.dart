import 'package:flutter/material.dart';
import 'package:islami/on_boarding/views/widgets/on_boarding_model.dart';
import 'package:islami/utils/app_colors.dart';

import '../../sebha_screen/main_tab.dart';

final List<OnBoardingModel> onboardingData = [
  OnBoardingModel(
    title: "",
    subTitle: "Welcome to Islami",
    image: "assets/images/Frame 3.png",
  ),
  OnBoardingModel(
    title: "Welcome to Islami",
    subTitle: "We Are Very Excited To Have You In Our Community",
    image: "assets/images/Frame 03.png",
  ),
  OnBoardingModel(
    title: "Reading the Quran",
    subTitle: "Read, and your Lord is the Most Generous",
    image: "assets/images/Frame 300.png",
  ),
  OnBoardingModel(
    title: "Bearish",
    subTitle: "Praise the name of your Lord, the Most High",
    image: "assets/images/Frame 31.png",
  ),
  OnBoardingModel(
    title: "Holy Quran Radio",
    subTitle:
        "You can listen to the Holy Quran Radio through the application for free and easily",
    image: "assets/images/Frame 320.png",
  ),
];

class OnBoardingView extends StatefulWidget {
  const OnBoardingView({super.key});

  @override
  State<OnBoardingView> createState() => _OnBoardingViewState();
}

class _OnBoardingViewState extends State<OnBoardingView> {
  final PageController controller = PageController();
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBlack,
      body: SafeArea(
          child: Column(
        children: [
          const SizedBox(
            height: 12,
          ),
          SizedBox(
              width: 350, child: Image.asset('assets/images/Group 31.png')),
          Expanded(
              child: PageView.builder(
                  controller: controller,
                  itemCount: onboardingData.length,
                  onPageChanged: (index) {
                    setState(() {
                      currentIndex = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    final item = onboardingData[index];
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          item.image,
                          height: 300,
                        ),
                        const SizedBox(height: 40),
                        Text(
                          item.title,
                          style: const TextStyle(
                            color: AppColors.gold,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 15),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 30),
                          child: Text(
                            item.subTitle,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: AppColors.gold,
                              fontSize: 16,
                            ),
                          ),
                        )
                      ],
                    );
                  })),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                currentIndex == 0
                    ? const SizedBox(width: 65,)
                    : TextButton(
                        onPressed: () {
                          controller.previousPage(
                            duration: const Duration(milliseconds: 400),
                            curve: Curves.ease,
                          );
                        },
                        child: const Text(
                          "Back",
                          style: TextStyle(color: AppColors.gold),
                        ),
                      ),

                OnboardingIndicator(currentIndex: currentIndex),
                TextButton(
                  onPressed: () {
                    if (currentIndex == onboardingData.length - 1) {
                      // go to home
                    } else {
                      controller.nextPage(
                        duration: const Duration(milliseconds: 400),
                        curve: Curves.ease,
                      );
                    }
                  },
                  child:currentIndex==4?  InkWell(
                    onTap: (){
                      Navigator.pushNamed(context, Main.routeName);
                    },
                    child: const Text(
                      "Finish",
                      style: TextStyle(
                        color: AppColors.gold,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ):const Text(
                    "Next",
                    style: TextStyle(
                      color: AppColors.gold,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18,),
        ],
      )),
    );
  }
}

class OnboardingIndicator extends StatelessWidget {
  final int currentIndex;

  const OnboardingIndicator({
    super.key,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        onboardingData.length,
        (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: currentIndex == index ? 12 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: currentIndex == index ? AppColors.gold : Colors.grey,
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }
}
