import 'package:flutter/material.dart';
import 'input_page.dart';
import 'colors.dart';
import 'package:get/get.dart';

class Homepage extends StatelessWidget {
  Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appColor.background,

      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text('  Welcome to metro guide!',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: appColor.font,
                  fontSize: 24,
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(onPressed: (){
                  Get.to(InputPage());
                },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.blue
                  ),
                  child: Text('Start',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18
                  ),
                  ),
                  ),
                // ElevatedButton(onPressed: (){},
                //   style: ElevatedButton.styleFrom(
                //       backgroundColor: Colors.white,
                //       foregroundColor: Colors.blue
                //   ),
                //   child: Text('see stations',
                //     style: TextStyle(
                //         fontWeight: FontWeight.bold,
                //         fontSize: 18
                //     ),
                //   ),
                // ),
              ],
            ),
          ],
        ),
      )
      ,
    );
  }
}
