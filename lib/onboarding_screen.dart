import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:quiz_app/signIn_screen.dart';
import 'package:quiz_app/signup_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.white,
        body: Column(
          children: [
            Container(
              padding: EdgeInsets.only(top: screenHeight * 0.1),
              child: Lottie.asset('assets/lottie/dashboard.json'),
            ),
            // Welcome Text
            Text(
                'Welcome To Quizzy',
              style: TextStyle(
                fontFamily: 'Lato',
                  fontSize: screenWidth * 0.08,
                  fontWeight: FontWeight.w700,

              ),
            ),

            // Slogan
            Container(
              padding: EdgeInsets.only(top: screenHeight * 0.02),
              child:  Text(
                  'Unleash Your Knowledge, One Quiz at a Time!',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: screenWidth * 0.035
                ),
              ),
            ),

            SizedBox(height: screenHeight * 0.04,),

            // Sign In Button
            ElevatedButton(
                onPressed: () {
                 Navigator.push(context, MaterialPageRoute(builder: (context) => SignInScreen()));
                },
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(50),
                    side: const BorderSide(color: Colors.grey, width: 0.5),
                  ),
                  backgroundColor: Colors.white
                ),
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 50, vertical: 12),
                  child: Text(
                    'Sign In',
                    style: TextStyle(
                      fontFamily: 'Italic',
                        fontSize: 18,
                      color: Colors.black
                    ),
                  ),
                ),
              ),

            // or text
            const Padding(
              padding: EdgeInsets.only(top: 4, bottom: 4),
              child: Text(
                  'or',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black
                ),
              ),
            ),

            // Sign Up Button
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => SignUpScreen()));
              },
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(50),
                  side: const BorderSide(color: Colors.grey, width: 0.5),
                ),
                backgroundColor: Colors.white,

              ),
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 50, vertical: 12),
                child: Text(
                  'Sign Up',
                  style: TextStyle(
                      fontSize: 18,
                    fontFamily: 'Italic',
                    color: Colors.black,
                  ),
                ),
              ),
            ),
          ],
        ),
    );
  }
}
