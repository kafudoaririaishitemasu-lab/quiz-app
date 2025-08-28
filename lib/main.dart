import 'package:flutter/material.dart';
import 'package:quiz_app/splash_screen.dart';

void main(){
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  // static Widget customNavigator(BuildContext context, Widget page){
  //   return MaterialApp(
  //     onGenerateRoute: (settings) {
  //       switch (settings.name) {
  //         case '/next':
  //           return PageRouteBuilder(
  //             pageBuilder: (context, animation, secondaryAnimation) =>
  //                 page,
  //             transitionsBuilder:
  //                 (context, animation, secondaryAnimation, child) {
  //               const begin = Offset(1.0, 0.0);
  //               const end = Offset.zero;
  //               const curve = Curves.easeInOut;
  //
  //               var tween = Tween(begin: begin, end: end)
  //                   .chain(CurveTween(curve: curve));
  //               var offsetAnimation = animation.drive(tween);
  //
  //               return SlideTransition(position: offsetAnimation, child: child);
  //             },
  //           );
  //         default:
  //           return MaterialPageRoute(builder: (context) => const SplashScreen());
  //       }
  //     },
  //   );
  //   // PageRouteBuilder(
  //   //   pageBuilder: (context, animation, secondaryAnimation) =>
  //   //       page,
  //   //   transitionsBuilder:
  //   //       (context, animation, secondaryAnimation, child) {
  //   //     const begin = Offset(1.0, 0.0);
  //   //     const end = Offset.zero;
  //   //     const curve = Curves.easeInOut;
  //   //
  //   //     var tween = Tween(begin: begin, end: end)
  //   //         .chain(CurveTween(curve: curve));
  //   //     var offsetAnimation = animation.drive(tween);
  //   //
  //   //     return SlideTransition(position: offsetAnimation, child: child);
  //   //   },
  //   // );
  // }
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}
