import 'package:flutter/material.dart';

class PixelatedCharacter extends StatefulWidget {
  @override
  State<PixelatedCharacter> createState() => _PixelatedCharacterState();
}

class _PixelatedCharacterState extends State<PixelatedCharacter>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _offsetAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);

    _offsetAnimation = Tween<double>(begin: 0, end: 20).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _offsetAnimation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _offsetAnimation.value),
          child: Center(
            child: Container(
              width: 60,
              height: 80,
              decoration: BoxDecoration(
                color: Colors.pinkAccent,
                border: Border.all(color: Colors.black, width: 2),
              ),
              child: Stack(
                children: [
                  // Head
                  Positioned(
                    top: 0,
                    left: 15,
                    child: Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color: Colors.pink,
                        border: Border.all(color: Colors.black, width: 2),
                      ),
                      child: Stack(
                        children: [
                          // Left eye
                          Positioned(
                            top: 8,
                            left: 6,
                            child: Container(
                              width: 4,
                              height: 4,
                              color: Colors.black,
                            ),
                          ),
                          // Right eye
                          Positioned(
                            top: 8,
                            right: 6,
                            child: Container(
                              width: 4,
                              height: 4,
                              color: Colors.black,
                            ),
                          ),
                          // Smile
                          Positioned(
                            bottom: 6,
                            left: 8,
                            child: Container(
                              width: 14,
                              height: 2,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Body
                  Positioned(
                    top: 32,
                    left: 10,
                    child: Container(
                      width: 40,
                      height: 30,
                      decoration: BoxDecoration(
                        color: Colors.pink[300],
                        border: Border.all(color: Colors.black, width: 2),
                      ),
                    ),
                  ),
                  // Left arm
                  Positioned(
                    top: 35,
                    left: 0,
                    child: Container(
                      width: 10,
                      height: 20,
                      decoration: BoxDecoration(
                        color: Colors.pinkAccent,
                        border: Border.all(color: Colors.black, width: 1),
                      ),
                    ),
                  ),
                  // Right arm
                  Positioned(
                    top: 35,
                    right: 0,
                    child: Container(
                      width: 10,
                      height: 20,
                      decoration: BoxDecoration(
                        color: Colors.pinkAccent,
                        border: Border.all(color: Colors.black, width: 1),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}


