// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';

class Page2 extends StatelessWidget {
  const Page2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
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
                Image.asset(
                  'assets/images/station.png',
                  height: 300,
                ),
                SizedBox(height: 10),
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.white, fontSize: 36),
                    children: const [
                      TextSpan(
                        text: 'Discover Powerful',
                      ),
                      TextSpan(
                        text: '\nFeatures',
                        style: TextStyle(
                          color: Color(0xFF00FA9A),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                 padding: EdgeInsets.only(top: 15),
                      child: const Align(
                        alignment: Alignment.center,
                        child: Text(
                          "     Explore a new way to stay connected with \n     your city's transit system. BusFlow makes \n     tracking buses easy, providing real-time \n     updates and reliable information to \n     streamline your journey. ",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                          ),
                        ),
                      ),)
              ],
            ),
          ),
        ],
      ),
    );
  }
}
