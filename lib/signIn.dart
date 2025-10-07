import 'dart:developer';

import 'package:coll_proj/forgot.dart';
import 'package:coll_proj/home_screen.dart';
import 'package:coll_proj/signUp.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SigninState();
}

class _SigninState extends State<SignIn> {
   bool _isObscure = true;
  TextEditingController username = TextEditingController();
  TextEditingController pass = TextEditingController();

  FirebaseAuth firebaseAuth = FirebaseAuth.instance;

  void LoginUsingFirebase() async {
  try {
    final signup = await firebaseAuth.signInWithEmailAndPassword(
      email: username.text.toString().trim(),//"abc@gmail.com", 
      password: pass.text.toString().trim()
    );
Navigator.of(context).push(MaterialPageRoute(builder: (context){
                    return const HomeScreen();
                  }));
    log("User logged in: ${signup.user?.uid}");
    log("User Login");
  } catch (e) {
    log("Error: $e");
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(40.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(width: MediaQuery.of(context).size.width, height: 60),
              SizedBox(
                height: 110,
                child: Text(
                  "Welcome Back!",
                  style: GoogleFonts.montserrat(
                    fontSize: 36,
                    fontWeight: FontWeight.w700,
                    color: const Color.fromRGBO(0, 0, 0, 1),
                  ),
                ),
              ),
              const SizedBox(height: 40),
              Container(
                height: 60,
                width: 350,
                decoration: BoxDecoration(
                  color: const Color.fromRGBO(243, 243, 243, 1),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: const Color.fromRGBO(168, 168, 168, 1),
                    width: 1,
                  ),
                ),
                child: TextField(
                  controller: username,
                  style: const TextStyle(fontSize: 20),
                  obscureText: false,

                  decoration: InputDecoration(
                    icon: const Icon(Icons.person),
                    border: InputBorder.none,
                    hintText: "Username or Email",
                    hintStyle: GoogleFonts.montserrat(
                      fontWeight: FontWeight.w500,
                      fontSize: 12,
                      color: const Color.fromRGBO(103, 103, 103, 1),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 40),
              Container(
                height: 60,
                width: 350,
                decoration: BoxDecoration(
                  color: const Color.fromRGBO(243, 243, 243, 1),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: const Color.fromRGBO(168, 168, 168, 1),
                    width: 1,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: TextField(
                    controller: pass,
                    style: const TextStyle(fontSize: 25),
                    obscureText: _isObscure,

                    decoration: InputDecoration(
                      icon: const Icon(Icons.lock),
                      suffixIcon: IconButton(
                        icon: Icon(_isObscure ? Icons.visibility_off : Icons.visibility,),
                        onPressed: () {
                          setState(() {
                            _isObscure=!_isObscure;
                          });
                        },),
                      border: InputBorder.none,
                      hintText: "Password",
                      hintStyle: GoogleFonts.montserrat(
                        fontWeight: FontWeight.w500,
                        fontSize: 12,
                        color: const Color.fromRGBO(103, 103, 103, 1),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 5),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return const Forgot();
                          },
                        ),
                      );
                    },
                    child: SizedBox(
                      child: Text(
                        "Forgot password?",
                        style: GoogleFonts.montserrat(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: const Color.fromRGBO(248, 55, 88, 1),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 50),
              GestureDetector(
                onTap: () {
                  
                  if(username.text.isNotEmpty && pass.text.isNotEmpty){
                      LoginUsingFirebase();
                  }
                  
                },
                child: Container(
                  height: 60,
                  width: 350,
                  decoration: BoxDecoration(
                    color: const Color.fromRGBO(248, 55, 88, 1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    "Login",
                    style: GoogleFonts.montserrat(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: const Color.fromRGBO(255, 255, 255, 1),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 50),
              SizedBox(
                child: Text(
                  "- OR Continue with -",
                  style: GoogleFonts.montserrat(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: const Color.fromRGBO(87, 87, 87, 1),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                height: 60,
                width: 210,
                child: Row(
                  children: [
                    Container(
                      height: 60,
                      width: 60,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: const Color.fromRGBO(252, 243, 246, 1),
                        border: Border.all(
                          color: const Color.fromRGBO(248, 55, 88, 1),
                        ),
                      ),
                      child: Image.asset("assets/google-logo.png", scale: 1.3),
                    ),
                    const SizedBox(width: 15),
                    Container(
                      height: 60,
                      width: 60,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: const Color.fromRGBO(252, 243, 246, 1),
                        border: Border.all(
                          color: const Color.fromRGBO(248, 55, 88, 1),
                        ),
                      ),
                      child: Image.asset("assets/apple-logo.png", scale: 1.4),
                    ),
                    const SizedBox(width: 15),
                    Container(
                      height: 60,
                      width: 60,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: const Color.fromRGBO(252, 243, 246, 1),
                        border: Border.all(
                          color: const Color.fromRGBO(248, 55, 88, 1),
                        ),
                      ),
                      child: Image.asset(
                        "assets/facebook-logo.png",
                        scale: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: 230,
                child: Row(
                  children: [
                    SizedBox(
                      child: Text(
                        "Create An Account",
                        style: GoogleFonts.montserrat(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: const Color.fromRGBO(87, 87, 87, 1),
                        ),
                      ),
                    ),
                    const SizedBox(width: 5),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) {
                              return const SignUp();
                            },
                          ),
                        );
                      },
                      child: SizedBox(
                        child: GestureDetector(
                          onTap: (){
                            Navigator.push(context, MaterialPageRoute(builder: (context){
                                return const SignUp();
                            }));
                          },
                          child: Text(
                            "Sign Up",
                            style: GoogleFonts.montserrat(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: const Color.fromRGBO(248, 55, 88, 1),
                              decoration: TextDecoration.underline,
                              decorationColor: const Color.fromRGBO(248, 55, 88, 1),
                            ),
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
      ),
    );
  }
}
