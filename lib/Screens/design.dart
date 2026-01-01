import 'package:flutter/material.dart';
import 'dart:async'; // For Stopwatch

void main() => runApp(MatchingGameApp());

class MatchingGameApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Remove debug symbol
      home: MatchingGameScreen(),
    );
  }
}

class MatchingGameScreen extends StatefulWidget {
  @override
  _MatchingGameScreenState createState() => _MatchingGameScreenState();
}

class _MatchingGameScreenState extends State<MatchingGameScreen> {
  List<String> imageUrls = [
    'assets/images/design_thinking1.jpg',
    'assets/images/design_thinking2.jpg',
    'assets/images/design_thinking3.jpg',
    'assets/images/design_thinking4.jpg',
    'assets/images/design_thinking5.jpg',
    'assets/images/design_thinking6.jpg',
    'assets/images/design_thinking7.jpg',
    'assets/images/design_thinking8.jpg',
    // Duplicate for matching
    'assets/images/design_thinking1.jpg',
    'assets/images/design_thinking2.jpg',
    'assets/images/design_thinking3.jpg',
    'assets/images/design_thinking4.jpg',
    'assets/images/design_thinking5.jpg',
    'assets/images/design_thinking6.jpg',
    'assets/images/design_thinking7.jpg',
    'assets/images/design_thinking8.jpg',
  ];

  List<bool> flipped = [];
  List<bool> matched = [];
  int firstFlippedIndex = -1;
  bool gameStarted = false;
  int previewChances = 2;
  bool flippingBlocked = false; // Prevents flipping during animations
  bool gameFinished = false;

  Stopwatch stopwatch = Stopwatch(); // Stopwatch to track time
  String elapsedTime = "00:00"; // Format time as minutes:seconds

  @override
  void initState() {
    super.initState();
    resetGame();
  }

  void resetGame() {
    setState(() {
      imageUrls.shuffle();
      flipped = List.generate(imageUrls.length, (index) => false);
      matched = List.generate(imageUrls.length, (index) => false);
      previewChances = 2;
      firstFlippedIndex = -1;
      gameStarted = false;
      gameFinished = false;
      elapsedTime = "00:00";
    });
  }

  void startGame() {
    setState(() {
      gameStarted = true;
      gameFinished = false;
      stopwatch.reset();
      stopwatch.start();
      flipped = List.generate(imageUrls.length, (index) => true); // Show all
      Future.delayed(Duration(seconds: 3), () {
        setState(() {
          flipped = List.generate(imageUrls.length, (index) => matched[index]); // Hide unmatched
        });
      });
    });
  }

  void previewImages() {
    if (previewChances > 0 && !flippingBlocked) {
      setState(() {
        if (stopwatch.isRunning) {
          // Add 5 seconds (5000 milliseconds) penalty to elapsed time
          int penaltyMilliseconds = 5000;
          int currentElapsed = stopwatch.elapsedMilliseconds + penaltyMilliseconds;

          elapsedTime = formatElapsedTime(currentElapsed); // Update elapsed time display
        }
        flipped = List.generate(imageUrls.length, (index) => true);
        previewChances--;
      });

      Future.delayed(Duration(seconds: 3), () {
        setState(() {
          flipped = List.generate(imageUrls.length, (index) => matched[index]); // Keep matched
        });
      });
    }
  }

  void flipCard(int index) {
    if (flippingBlocked || flipped[index] || matched[index]) return;

    setState(() {
      flipped[index] = true;

      if (firstFlippedIndex == -1) {
        firstFlippedIndex = index;
      } else {
        flippingBlocked = true; // Block further flips while processing
        if (imageUrls[firstFlippedIndex] == imageUrls[index]) {
          // Match found
          matched[firstFlippedIndex] = true;
          matched[index] = true;
          Future.delayed(Duration(milliseconds: 300), () {
            setState(() {
              firstFlippedIndex = -1;
              flippingBlocked = false;
            });
          });
        } else {
          // Not a match
          Future.delayed(Duration(seconds: 1), () {
            setState(() {
              flipped[firstFlippedIndex] = false;
              flipped[index] = false;
              firstFlippedIndex = -1;
              flippingBlocked = false;
            });
          });
        }
      }
    });

    // Check if all cards are matched
    if (matched.every((match) => match)) {
      stopwatch.stop();
      setState(() {
        gameFinished = true;
        elapsedTime = formatElapsedTime(stopwatch.elapsedMilliseconds);
      });
    }
  }

  String formatElapsedTime(int milliseconds) {
    int seconds = (milliseconds ~/ 1000) % 60;
    int minutes = (milliseconds ~/ 60000);
    return "${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF03224c), Color.fromARGB(255, 0, 0, 0)], // Green to Blue Gradient
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: !gameStarted
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: startGame,
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                        backgroundColor: Color(0xFF00FA9A),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: Text(
                        'Start Game',
                        style: TextStyle(fontSize: 20, color: Colors.white),
                      ),
                    ),
                  ],
                )
              : gameFinished
                  ? Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset('assets/images/win.png'), // Your new image
                        SizedBox(height: 20),
                        Text(
                          "Time: $elapsedTime",
                          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                        SizedBox(height: 20),
                        ElevatedButton(
                          onPressed: () {
                            resetGame();
                            startGame();
                          },
                          style: ElevatedButton.styleFrom(
                            padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                            backgroundColor: Color(0xFF03224c),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          child: Text(
                            'Restart Game',
                            style: TextStyle(fontSize: 20, color: Colors.white),
                          ),
                        ),
                      ],
                    )
                  : Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GridView.builder(
                          padding: EdgeInsets.all(16),
                          shrinkWrap: true,
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 4,
                            mainAxisSpacing: 10,
                            crossAxisSpacing: 10,
                          ),
                          itemCount: imageUrls.length,
                          itemBuilder: (context, index) {
                            return GestureDetector(
                              onTap: () {
                                if (!flipped[index] && !matched[index]) {
                                  flipCard(index);
                                }
                              },
                              child: AnimatedContainer(
                                duration: Duration(milliseconds: 300),
                                decoration: BoxDecoration(
                                  color: flipped[index] || matched[index]
                                      ? Colors.white
                                      : Colors.grey[300],
                                  borderRadius: BorderRadius.circular(8),
                                  boxShadow: (flipped[index] || matched[index])
                                      ? [
                                          BoxShadow(
                                            color: Colors.greenAccent,
                                            blurRadius: 10,
                                            spreadRadius: 2,
                                          )
                                        ]
                                      : [],
                                ),
                                child: flipped[index] || matched[index]
                                    ? Image.asset(imageUrls[index], fit: BoxFit.cover)
                                    : Icon(Icons.help, size: 50, color: Colors.blue),
                              ),
                            );
                          },
                        ),
                        SizedBox(height: 20),
                        ElevatedButton.icon(
                          onPressed: previewChances > 0 ? previewImages : null,
                          icon: Icon(Icons.visibility, color: Colors.white),
                          label: Text(
                            previewChances > 0
                                ? "Preview Images (${previewChances} left)"
                                : "No Previews Left",
                            style: TextStyle(color: Colors.white),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF00FA9A),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                        ),
                      ],
                    ),
        ),
      ),
    );
  }
}
