import 'package:coll_proj/splashScreen2.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';


class Splashscreen1 extends StatefulWidget {
  const Splashscreen1({super.key});

  @override
  State<Splashscreen1> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen1> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) {
            return const Splashscreen2();
          },
        ),
      ); // Navigates to the main screen
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/logo.png"),
            const SizedBox(width: 10),
            Text(
              "Stylish",
              style: GoogleFonts.libreCaslonText(
                fontSize: 40,
                fontWeight: FontWeight.w700,
                color: const Color.fromRGBO(248, 55, 88, 1),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
