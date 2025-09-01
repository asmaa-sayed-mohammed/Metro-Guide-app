import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'input_page.dart';

class HomePage extends StatelessWidget
{
    const HomePage({super.key});

    @override
    Widget build(BuildContext context) 
    {
        return Scaffold(
            body: Stack(
                children: [
                    // Background Image
                    Positioned.fill(
                        child: Image.asset(
                            "assets/images/metro guide.jpg",
                            // fit: BoxFit.cover,
                        ),
                    ),

                    // Semi-transparent overlay (optional for contrast)
                    // Positioned.fill(
                    //   child: Container(
                    //     color: Colors.black.withOpacity(0.3),
                    //   ),
                    // ),

                    // Button Positioned at the bottom
                    Align(
                        alignment: Alignment.bottomCenter,
                        child: Padding(
                            padding: const EdgeInsets.only(bottom: 40),
                            child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF1565C0), // deep blue
                                    minimumSize: const Size(220, 55),
                                    shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(30),
                                    ),
                                    elevation: 8,
                                    shadowColor: Colors.blueAccent,
                                ),
                                onPressed: ()
                                {
                                    Get.to(InputPage());
                                },
                                child: const Text(
                                    "Start Your Journey",
                                    style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                    ),
                                ),
                            ),
                        ),
                    ),
                ],
            ),
        );
    }
}
