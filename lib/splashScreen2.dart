
import 'package:coll_proj/getstarted.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Splashscreen2 extends StatefulWidget {
  const Splashscreen2({super.key});

  @override
  State<Splashscreen2> createState() => _Splashscreen2State();
}

class _Splashscreen2State extends State<Splashscreen2> {
  int index1 = 0;
  List<String> SSImages = [
    "assets/ss1.png",
    "assets/ss2.png",
    "assets/ss3.png",
  ];
  List<String> SSText = ["Choose Products", "Make Payment", "Get Your Order"];
  List<String> SSDesc = [
    "Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit.",
    "Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit.",
    "Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit.",
  ];
  List<String> SSFloat1 = ["Next", "Next", "Get Started"];
  List<String> SSFloat2 = [" ", "Prev", "Prev"];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Expanded(
              child: Column(
                children: [
                  const SizedBox(height: 40),
                  SizedBox(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          child: Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(text: "${index1 + 1}"),
                                TextSpan(
                                  text: "/",
                                  style: GoogleFonts.montserrat(
                                    color: const Color.fromRGBO(160, 160, 161, 1),
                                  ),
                                ),
                                TextSpan(
                                  text: "${SSImages.length}",
                                  style: GoogleFonts.montserrat(
                                    color: const Color.fromRGBO(160, 160, 161, 1),
                                  ),
                                ),
                              ],
                            ),
                            style: GoogleFonts.montserrat(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const Getstarted(),
                              ),
                            );
                          },
                          child: SizedBox(
                            child: Text(
                              "Skip",
                              style: GoogleFonts.montserrat(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: const Color.fromRGBO(0, 0, 0, 1),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: MediaQuery.of(context).size.height * 0.5,
                    width: MediaQuery.of(context).size.width,
                    child: Center(child: Image.asset(SSImages[index1])),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    height: 30,
                    child: Text(
                      SSText[index1],
                      style: GoogleFonts.montserrat(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: const Color.fromRGBO(0, 0, 0, 1),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    height: 80,
                    child: Text(
                      SSDesc[index1],
                      textAlign: TextAlign.center,
                      style: GoogleFonts.montserrat(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: const Color.fromRGBO(0, 0, 0, 1),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            //bottom buttons
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 20.0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () {
                      if (index1 > 0) {
                        index1--;
                      }
                      setState(() {});
                    },
                    child: SizedBox(
                      height: 30,
                      child: Text(
                        SSFloat2[index1],
                        style: GoogleFonts.montserrat(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: const Color.fromRGBO(196, 196, 196, 1),
                        ),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      if (index1 == SSFloat1.length - 1) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const Getstarted(),
                          ),
                        );
                      }
                      if (index1 < SSFloat1.length - 1) {
                        index1++;
                      }

                      setState(() {});
                    },
                    child: SizedBox(
                      height: 30,
                      child: Text(
                        SSFloat1[index1],
                        style: GoogleFonts.montserrat(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: const Color.fromRGBO(248, 55, 88, 1),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
