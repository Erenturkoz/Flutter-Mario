import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mario/button.dart';
import 'package:mario/jumpingMario.dart';
import 'package:mario/mario.dart';
import 'package:mario/mushrooms.dart';

class Game extends StatefulWidget {
  const Game({super.key});

  @override
  State<Game> createState() => _GameState();
}

class _GameState extends State<Game> {
  static double marioY = 1;
  static double marioX = 0;
  double marioSize = 50;
  double shroomX = 0.5;
  double shroomY = 1;
  double time = 0;
  double height = 0;
  double initialHeight = marioY;
  String direction = "right";
  bool midRun = false;
  bool midJump = false;
  var gameFont = GoogleFonts.pressStart2p(
    textStyle: TextStyle(color: Colors.white, fontSize: 20),
  );

  void eatShroom() {
    if ((marioX - shroomX).abs() < 0.1 && (marioY - shroomY).abs() < 0.1) {
      setState(() {
        marioSize = 80;
        shroomX = 2;
      });
    }
  }

  void preJump() {
    time = 0;
    initialHeight = marioY;
  }

  void jump() {
    if (midJump == false) {
      preJump();
      midJump = true;
      Timer.periodic(Duration(milliseconds: 50), (timer) {
        time += 0.05;
        height = -4.9 * time * time + 5 * time;

        if (initialHeight - height > 1) {
          marioY = 1;
          midJump = false;
          timer.cancel();
        } else {
          marioY = initialHeight - height;
        }
        setState(() {});
      });
    }
  }

  void moveRight() {
    direction = "right";
    eatShroom();
    Timer.periodic(Duration(milliseconds: 50), (timer) {
      eatShroom();
      if (MyButton().isHoldingButton() == true && (marioX + 0.02) < 1) {
        setState(() {
          marioX += 0.02;
          midRun = !midRun;
        });
      } else {
        timer.cancel();
      }
    });

    setState(() {
      marioX += 0.02;
    });
  }

  void moveLeft() {
    direction = "left";
    eatShroom();
    Timer.periodic(Duration(milliseconds: 50), (timer) {
      eatShroom();
      if (MyButton().isHoldingButton() == true && (marioX - 0.02) > -1) {
        setState(() {
          marioX -= 0.02;
          midRun = !midRun;
        });
      } else {
        timer.cancel();
      }
    });

    setState(() {
      marioX -= 0.02;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Expanded(
            flex: 4,
            child: Stack(
              children: [
                Container(
                  color: Colors.blue,
                  child: AnimatedContainer(
                    alignment: Alignment(marioX, marioY),
                    duration: Duration(milliseconds: 0),
                    child: midJump
                        ? JumpingMario(size: marioSize, direction: direction)
                        : MyMario(
                            direction: direction,
                            midRun: midRun,
                            size: marioSize,
                          ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Column(
                        children: [
                          Text("MARİO", style: gameFont),
                          SizedBox(height: 20),
                          Text("0000", style: gameFont),
                        ],
                      ),
                      Column(
                        children: [
                          Text("WORLD", style: gameFont),
                          SizedBox(height: 20),
                          Text("1-1", style: gameFont),
                        ],
                      ),
                      Column(
                        children: [
                          Text("TİME", style: gameFont),
                          SizedBox(height: 20),
                          Text("9999", style: gameFont),
                        ],
                      ),
                    ],
                  ),
                ),
                Container(
                  alignment: Alignment(shroomX, shroomY),
                  child: Mushrooms(),
                ),
              ],
            ),
          ),
          Container(height: 10, color: Colors.green),
          Expanded(
            flex: 1,
            child: Container(
              color: Colors.brown,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  MyButton(
                    child: Icon(Icons.arrow_back, color: Colors.white),
                    fonction: moveLeft,
                  ),
                  MyButton(
                    child: Icon(Icons.arrow_upward, color: Colors.white),
                    fonction: jump,
                  ),
                  MyButton(
                    child: Icon(Icons.arrow_forward, color: Colors.white),
                    fonction: moveRight,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

void back() {
  print("geri");
}

void forward() {
  print("ileri");
}

void jump() {
  print("zıpla");
}
