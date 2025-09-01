import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:untitled1/metroRoute.dart';
import 'colors.dart';

class ShowRoutes extends StatelessWidget {
   ShowRoutes({super.key});

  @override
  Widget build(BuildContext context) {
    List<metroRoute> metroRoutes = Get.arguments;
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
                  Column(
                    children: route.route.map((station) {
                      return ListTile(
                        leading: Icon(Icons.train),
                        title: Text(station),
                      );
                    }).toList(),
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
