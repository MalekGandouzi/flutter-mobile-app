// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:bus_flow_dev/Screens/found.dart';
import 'package:bus_flow_dev/Screens/lost_plus.dart';
import 'package:bus_flow_dev/palette.dart';

class Lost extends StatelessWidget {
  const Lost({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity, 
        height: double.infinity, 
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFF03224c),
              Colors.black, 
            ],
          ),
        ),
        child: SingleChildScrollView(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center, 
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.fromLTRB(30, 50, 30, 10), 
                  child: RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      style: kHeading.copyWith(height: 5),
                      children: const [
                        TextSpan(
                          text: 'Lost ',
                          style: TextStyle(
                            color: Colors.white,
                          ),
                        ),
                        TextSpan(
                          text: '& Found ',
                          style: TextStyle(
                            color: Color(0xFF00FA9A),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: Text(
                    "The Lost & Found offers a convenient platform for users to report lost items and browse through found objects, facilitating easy recovery of belongings lost on the bus network.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.white70,
                    ),
                  ),
                ),
                SizedBox(height: 150), 
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const LostPlusPage()));
                  },
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    backgroundColor: const Color(0xFF00FA9A),
                    minimumSize: const Size(175, 40),
                  ),
                  child: const Text(
                    'I lost item',
                    style: TextStyle(color: Colors.white, fontSize: 23),
                  ),
                ),
                SizedBox(height: 20), 
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const Found()));
                  },
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    backgroundColor: Colors.white,
                    minimumSize: const Size(175, 40),
                  ),
                  child: const Text(
                    'I found item',
                    style: TextStyle(color: Color(0xFF00FA9A), fontSize: 23),
                  ),
                ),
                
              ],
            ),
          ),
        ),
      ),
    );
  }
}
