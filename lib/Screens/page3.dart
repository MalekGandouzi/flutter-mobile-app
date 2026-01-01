// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:bus_flow_dev/palette.dart'; 

class Page3 extends StatelessWidget {
  const Page3({Key? key});

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      backgroundColor: Colors.transparent, // Set background color to transparent
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black, // Black
                  const Color(0xFF03224c), // Dark blue
                ],
              ),
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center, 
              children: [
                SizedBox(height: 100), 
                Image.asset(
                  'assets/images/guid.png',
                  height: 250,
                ),
                SizedBox(height: 50), 
                Align(
                  alignment: Alignment.center,
                  child: RichText(
                    text: TextSpan(
                      style: kHeading.copyWith(height: 1.2),
                      children: const [
                        TextSpan(
                          text: 'Experience a smarter ',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 36
                          ),
                        ),
                        TextSpan(
                          text: '\n     Way to navigate',
                          style: TextStyle(
                            color: Color(0xFF00FA9A),
                            fontSize: 36
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 12, left: 16, right: 16), 
                  child: Text(
                    "  With ''BusFlow'', you can track buses in real-time\nOur user-friendly interface ensures a seamless      \n experience, so you can focus on your journey, \nnot the details.",
                    textAlign: TextAlign.center, // Center align the text
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
