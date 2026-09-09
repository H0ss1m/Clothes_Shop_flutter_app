import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class Onboard extends StatefulWidget {
  const Onboard({super.key});

  @override
  State<Onboard> createState() => _OnboardState();
}

class _OnboardState extends State<Onboard> {
  final PageController controller = PageController();
  int currentPage = 0;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            if (currentPage != 2) header(context: context),
            Expanded(
              child: PageView.builder(
                itemCount: 3,
                controller: controller,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return buildPage(index);
                },
                onPageChanged: (index) {
                  setState(() {
                    currentPage = index;
                  });
                },
              ),
            ),
            bottomBar(controller: controller, currentPage: currentPage, context: context),
          ],
        ),
      ),
    );
  }
}

// Header with skip button
Widget header({required BuildContext context}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.end,
    children: [
      TextButton(
        onPressed: () {
          // TODO: Persist onboarding completed status (e.g., SharedPreferences) on Skip
          // Navigate to get started page
          Navigator.pushReplacementNamed(context, '/getStart');
        },
        child: const Text(
          'Skip',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    ],
  );
}

// Bottom bar with smooth page indicator
Widget bottomBar({
  required PageController controller,
  required int currentPage,
  required BuildContext context,
}) {
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Row(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // TODO: Fix the bottom alignment and spacing across different screen aspect ratios
        SmoothPageIndicator(
          controller: controller, // PageController
          count: 3,
          effect: ExpandingDotsEffect(
            activeDotColor: Colors.black,
            dotColor: Colors.grey,
            dotHeight: 9,
            dotWidth: 9,
            expansionFactor: 3,
          ), // your preferred effect
          // onDotClicked: (index) {},
        ),
        TextButton(
          onPressed: () {
            if (controller.page == 2) {
              // TODO: Persist onboarding completed status in SharedPreferences on finish
              // Navigate to get started page
              Navigator.pushReplacementNamed(context, '/getStart');
            } else {
              controller.nextPage(
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeInOut,
              );
            }
          },
          child: Text(
            currentPage == 2 ? 'Get Started' : 'Next',
            style: const TextStyle(
              color: Colors.black,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    ),
  );
}

// TODO: Refactor hardcoded page widgets into a reusable OnboardingPage item model and widget
// Page builder
Widget buildPage(int index) {
  return index == 0
      ? pageOne()
      : index == 1
      ? pageTwo()
      : pageThree();
}

// Pages
Widget pageOne() {
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    mainAxisSize: .max,
    children: [
      Center(child: SvgPicture.asset('assets/images/onboard_1.svg')),
      Text(
        'Choose Products',
        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
      Text(
        'Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit.',
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 16, color: Colors.grey),
        overflow: TextOverflow.clip,
      ),
    ],
  );
}

Widget pageTwo() {
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    mainAxisSize: .max,
    children: [
      Center(child: SvgPicture.asset('assets/images/onboard_2.svg')),
      Text(
        'Make Payment',
        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
      Text(
        'Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit.',
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 16, color: Colors.grey),
        overflow: TextOverflow.clip,
      ),
    ],
  );
}

Widget pageThree() {
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    mainAxisSize: .max,
    children: [
      Center(child: SvgPicture.asset('assets/images/onboard_3.svg')),
      Text(
        'Get Your Order',
        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
      Text(
        'Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit.',
        overflow: TextOverflow.clip,
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 16, color: Colors.grey),
      ),
    ],
  );
}
