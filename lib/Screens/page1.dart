

import 'package:flutter/material.dart';
import 'package:bus_flow_dev/palette.dart'; 

class Page1 extends StatelessWidget {
  const Page1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black, 
                  Color(0xFF03224c), 
                ],
              ),
            ),
          ),
         
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/Bus.png',
                  height: 200,
                ),
                SizedBox(height: 50),
                Align(
                  alignment: Alignment.center,
                  child: RichText(
                    text: TextSpan(
                      style: kHeading.copyWith(height: 1.2), 
                      children: const [
                        TextSpan(
                          text: 'Welcome to ',
                          style: TextStyle(
                            color: Colors.white,
                          ),
                        ),
                        TextSpan(
                          text: '\n  Bus Flow ',
                          
                          style: TextStyle(
                            color: Color(0xFF00FA9A),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const Padding( 
              padding: EdgeInsets.only(top: 15),
              child: Align(
                alignment: Alignment.center,
                child: Text(
                  "Explore a new way to stay connected\nwith your city's transit system.\nBusFlow makes tracking buses easy,\n     providing real-time updates and reliable \n   information to streamline your journey.",
                  textAlign: TextAlign.center, 
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),))
              ],
            ),
          ),
        ],
      ),
    );
  }
}
