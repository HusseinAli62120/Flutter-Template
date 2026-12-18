import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  final int _avatarHeight = 84;
  final int _topBannerHeight = 120;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          height: 225,
          width: 300,
          decoration: BoxDecoration(
            border: BoxBorder.all(width: 1, color: Colors.grey.shade700),
            borderRadius: BorderRadius.circular(10),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Stack(
              children: [
                // Banner
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  height: _topBannerHeight.toDouble(),
                  child: Container(
                    decoration: BoxDecoration(color: Colors.blue.shade800),
                  ),
                ),

                // Chip
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade900,
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Text(
                      "Pro",
                      style: TextStyle(color: Colors.blue.shade100),
                    ),
                  ),
                ),

                // Bottom banner
                Positioned.fill(
                  top: 120,
                  child: Container(
                    decoration: BoxDecoration(color: Colors.grey.shade900),
                  ),
                ),

                // Avatar
                Positioned.fill(
                  top: 120 - (_avatarHeight / 2),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        width: _avatarHeight.toDouble(),
                        height: _avatarHeight.toDouble(),
                        decoration: BoxDecoration(
                          color: Colors.deepOrange.shade900,
                          borderRadius: BorderRadius.circular(100),
                          border: Border.all(
                            width: 4,
                            color: Colors.grey.shade900,
                          ),
                        ),
                        child: ClipRRect(
                          clipBehavior: Clip.none,
                          child: Stack(
                            alignment: AlignmentGeometry.center,
                            children: [
                              Text(
                                "SA",
                                style: TextStyle(
                                  color: Colors.orange.shade100,
                                  fontSize: 20,
                                ),
                              ),
                              Positioned(
                                bottom: 0,
                                right: 2,
                                child: Container(
                                  width: 10,
                                  height: 10,
                                  decoration: BoxDecoration(
                                    color: Colors.green,
                                    borderRadius: BorderRadius.circular(100),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      Text(
                        "Salah Abul-khair",
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                      Text(
                        "Flutter Developer",
                        style: TextStyle(color: Colors.grey, fontSize: 16),
                      ),
                    ],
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
