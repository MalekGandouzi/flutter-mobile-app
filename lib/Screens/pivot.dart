import 'package:bus_flow_dev/screens/screens.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class pivot extends StatefulWidget {
  pivot({super.key});
  

  @override
  _SplashState createState() => _SplashState();
}

class _SplashState extends State<pivot> {
  final _controller = PageController();
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
          backgroundColor: Color(0xFF03224c),
           body: Column(
        children: [
          Flexible(
            child: PageView(
              controller: _controller,
              onPageChanged: (int page) {
                setState(() {
                  _currentPage = page;
                });
              },
              children: [Page1(),Page2(),Page3(),],
            ),
          ),
          Stack(
            children: [
              Container(
                padding: EdgeInsets.only(bottom: 30),
                child: Align(
                  alignment: Alignment.center,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_currentPage < 2) {
                        _controller.nextPage(
                          duration: Duration(milliseconds: 500),
                          curve: Curves.ease,
                        );
                      } else {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => Login()),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                        backgroundColor: Color(0xFF00FA9A),
                        minimumSize: Size(250, 50)),
                    child: Text(
                      _currentPage < 2 ? 'Next' : "Let's get started ",
                      style: TextStyle(fontSize: 20, color: Colors.white),
                    ),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 30),
            child: SmoothPageIndicator(
              controller: _controller,
              count: 3,
              effect: JumpingDotEffect(
                activeDotColor: Color(0xFF00FA9A),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
