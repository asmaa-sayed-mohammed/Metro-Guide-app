import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'colors.dart';
import 'show_routes.dart';
import 'find_routes.dart';

class DetailsPage extends StatelessWidget {
  DetailsPage({super.key});

  final categories = ['Special Needs', 'Over 60', 'Public'];
  final category = 'Public'.obs;
  final metroFeatures = Metro();
  final price = 0.obs;
  final time = 0.obs;
  final length = 0.obs;
  final visible = false.obs;
  final enable = false.obs;
  final controller = TextEditingController();



  @override
  Widget build(BuildContext context) {
    List<List<String>> stations = Get.arguments;
    controller.text = category.value;
    final widgets = <Widget>[
      Padding(
        padding: const EdgeInsets.all(12.0),
        child: Text(
          'Fill this to know the cost.',
          style: TextStyle(
            color: appColor.background,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),

      // category dropdown

      Padding(
        padding: const EdgeInsets.all(8.0),
        child: DropdownMenu(
          width: double.infinity,
          hintText: 'choose the category...',
          enableFilter: false,
          enableSearch: false,
          requestFocusOnTap: true,

          onSelected: (value) => category.value = value ?? 'Public',
          controller: controller,
          dropdownMenuEntries: [
            for (var item in categories)
              DropdownMenuEntry(value: item, label: item)
          ],
        ),
      ),

      // Submit button
      Obx(() {
        return Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: ElevatedButton(
            onPressed: category.value.isNotEmpty
                ? () {
              final start = stations.last.first;
              final end = stations.last.last;

              length.value = metroFeatures.calculateNumOfStations(stations.first);
              price.value = metroFeatures.calculateFare(length.value, category: category.value);
              time.value = metroFeatures.calculateTime(length.value);

              visible.value = true;
              category.value = '';
              controller.clear();
              enable.value = true;
            }
                : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: appColor.background,
            ),
            child: Text(
              'Submit',
              style: TextStyle(
                color: appColor.font,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ),
        );
      }),

      // Price card
      Obx(() {
        if (!visible.value) return SizedBox();
        return SizedBox(
          width: 400,
          height: 50,
          child: Card(
            color: appColor.mainButton,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: BorderSide(color: Colors.blue, width: 2),
            ),
            child: Center(
              child: Text(
                'The cost is: $price',
                style: TextStyle(
                  color: appColor.font,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        );
      }),

      // Time card
      Obx(() {
        if (!visible.value) return SizedBox();
        return SizedBox(
          width: 400,
          height: 50,
          child: Card(
            color: appColor.mainButton,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: BorderSide(color: Colors.blue, width: 2),
            ),
            child: Center(
              child: Text(
                'The trip will take approximately: $time',
                style: TextStyle(
                  color: appColor.font,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        );
      }),

      // Stations card
      Obx(() {
        if (!visible.value) return SizedBox();
        return SizedBox(
          width: 400,
          height: 100,
          child: Card(
            color: appColor.mainButton,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(color: Colors.blue, width: 2),
            ),
            child: Center(
              child: Text(
                'The number of stations is: ${length.value}\n'
                    'From: ${stations.last.first} to: ${stations.last.last}',
                style: TextStyle(
                  color: appColor.font,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        );
      }),

      // Action buttons
      Padding(
        padding: const EdgeInsets.only(top: 40),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Obx(() {
              return ElevatedButton(
                onPressed: enable.value
                    ?() {Get.to(ShowRoutes(), arguments: stations);}
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: appColor.background,
                ),
                child: Text(
                  'Show all routes',
                  style: TextStyle(
                    color: appColor.font,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              );
            }),
            ElevatedButton(
              onPressed: (){Get.back();},
              style: ElevatedButton.styleFrom(
                backgroundColor: appColor.background,
              ),
              child: Text(
                'Back',
                style: TextStyle(
                  color: appColor.font,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
          ],
        ),
      ),
    ];

    return Scaffold(
      body: SafeArea(
        child: ListView.builder(
          itemCount: widgets.length,
          itemBuilder: (context, index) => widgets[index],
        ),
      ),
    );
  }
}
