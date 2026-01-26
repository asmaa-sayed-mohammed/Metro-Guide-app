import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'colors.dart';

class ShowRoutes extends StatelessWidget {
   ShowRoutes({super.key});

  @override
  Widget build(BuildContext context) {
    List<List<String>> metroRoutes = Get.arguments;
    return  Scaffold(
      appBar: AppBar(
        backgroundColor: appColor.background,
        iconTheme: IconThemeData(color: appColor.font, size: 18),
      ),
      body: ListView.builder(
        itemCount: metroRoutes.length,
        itemBuilder: (context, routeIndex) {
          final route = metroRoutes[routeIndex];
          return Card(
            margin: EdgeInsets.all(8),
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Route ${routeIndex + 1}',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  ListView.builder(
                    itemCount: route.length,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(), // منع Scroll داخلي
                    itemBuilder: (context, stationIndex) {
                      return ListTile(
                        leading: Icon(Icons.train),
                        title: Text(route[stationIndex]),
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
