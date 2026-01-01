
import 'package:bus_flow_dev/Screens/home_pg.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lottie/lottie.dart';

class Splash extends StatefulWidget {
  const Splash({Key? key}) : super(key: key);

  @override
  _SplashState createState() => _SplashState();
}



class _SplashState extends State<Splash> {
  @override
void initState() {
  super.initState();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive);
  Future.delayed( Duration(seconds: 5), () {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: 
      (_)=> HomePage())
    );
    
  });
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF03224c),
      body: Center(
        child: Stack(
          children: <Widget>[
            Positioned.fill(
              child: Lottie.network(
                'https://lottie.host/273d574f-bdb4-4e79-8124-0566eb9e46a1/EI0X4dqulU.json',
              ),
            ),
            
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 50.0), 
                child: RichText(
                  text: const TextSpan(
                    style: TextStyle(
                      fontSize: 40.0, 
                      fontWeight: FontWeight.bold, 
                    ),
                    children: <TextSpan>[
                      TextSpan(
                        text: 'Bus ',
                        style: TextStyle(
                          color: Colors.white, 
                        ),
                      ),
                      TextSpan(
                        text: 'Flow',
                        style: TextStyle(
                          fontStyle: FontStyle.italic,
                          color: Color(0xFF00FA9A), 
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
