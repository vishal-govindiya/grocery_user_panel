import 'package:flutter/material.dart';

import '../../Widgets/common_button.dart';
import '../SignIn/signIn_screen.dart';


class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SizedBox(
              height: double.infinity,
              width: double.infinity,
              child: Image.asset("assets/images/onBoarding.png",fit: BoxFit.fill,)),
          Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Image.asset("assets/images/intro_bg_tran.png")),
          SizedBox(
            width: double.infinity,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    "assets/images/carrot.png",
                    color: Colors.white,
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  const Text("Welcome \n to our store",
                      style: TextStyle(
                          fontSize: 30,
                          color: Colors.white,
                          fontWeight: FontWeight.w900),
                      textAlign: TextAlign.center),
                  const SizedBox(
                    height: 10,
                  ),
                  const Text("get your groceries in as fast as one hour",
                      style: TextStyle(color: Colors.white)),
                  const SizedBox(
                    height: 10,
                  ),
                  CommonButton(
                      title: "Get Started ",
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      callback: () {
                        // Navigate signIn Screen
                        Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SignInScreen(),
                            ),
                                (route) => false);
                      },
                      isLoading: false)
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
