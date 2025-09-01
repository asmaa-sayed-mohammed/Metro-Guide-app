import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:untitled1/colors.dart';
import 'package:untitled1/metroRoute.dart';
import 'package:untitled1/show_routes.dart';
import 'find_routes.dart';

class DetailsPage extends StatelessWidget
{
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
    Widget build(BuildContext context)
    {
        List<metroRoute> stations = Get.arguments;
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

            // Category dropdown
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
            Obx(()
                {
                    return Padding(
                        padding: const EdgeInsets.only(bottom: 8.0),
                        child: ElevatedButton(
                            onPressed: category.value.isNotEmpty
                                ? ()
                                {
                                    // final start = stations.last.first;
                                    // final end = stations.last.last;

                                    length.value =
                                    metroFeatures.calculateNumOfStations((stations.first.route));
                                    price.value = metroFeatures.calculateFare(
                                        length.value,
                                        category: category.value);
                                    time.value = metroFeatures.calculateTime(length.value);

                                    visible.value = true;
                                    category.value = '';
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
                }
            ),

            // Price card
            Obx(()
                {
                    if (!visible.value) return const SizedBox();
                    return Card(
                        margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                        color: Colors.green,
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                        ),
                        child: SizedBox(
                            height: 60,
                            child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                        Icon(Icons.attach_money, color: appColor.font, size: 26),
                                        const SizedBox(width: 10),
                                        Text(
                                            'The cost is: ${price.value}',
                                            style: TextStyle(
                                                color: appColor.font,
                                                fontSize: 18,
                                                fontWeight: FontWeight.bold,
                                            ),
                                        ),
                                    ],
                                ),
                            ),
                        ),
                    );
                }
            ),

            // Time card
            Obx(()
                {
                    if (!visible.value) return const SizedBox();
                    return Card(
                        margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                        color: Colors.orangeAccent,
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                        ),
                        child: SizedBox(
                            height: 80,
                            child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                        Icon(Icons.access_time, color: appColor.font, size: 26),
                                        const SizedBox(width: 10,),
                                        Text(
                                            'Trip duration: ${time.value}',
                                            style: TextStyle(
                                                color: appColor.font,
                                                fontSize: 18,
                                                fontWeight: FontWeight.bold,
                                            ),
                                        ),
                                    ],
                                ),
                            ),
                        ),
                    );
                }
            ),

            // Stations card
            Obx(()
                {
                    if (!visible.value) return const SizedBox();
                    return Card(
                        margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                        color: Colors.cyan,
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                        ),
                        child: SizedBox(
                            height: 100,
                            child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                        Icon(Icons.train, color: appColor.font, size: 26),
                                        const SizedBox(width: 10),
                                        Expanded(
                                            child: Text(
                                                'Number of stations is: ${length.value}\n'
                                                'From: ${stations.first.route.first}\n to: ${stations.first.route.last}',
                                                textAlign: TextAlign.start,
                                                style: TextStyle(
                                                    color: appColor.font,
                                                    fontSize: 18,
                                                    fontWeight: FontWeight.bold,
                                                ),
                                            ),
                                        ),
                                    ],
                                ),
                            ),
                        ),
                    );
                }
            ),

            // Action buttons
            Padding(
                padding: const EdgeInsets.only(top: 40),
                child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                        Obx(()
                            {
                                return ElevatedButton(
                                    onPressed: enable.value
                                        ? ()
                                        {
                                            Get.to(ShowRoutes(), arguments: stations);
                                            controller.clear();
                                        }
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
                            }
                        ),
                        ElevatedButton(
                            onPressed: ()
                            {
                                controller.clear();
                                Get.back();
                            },
                            style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.red,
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
            appBar: AppBar(
                backgroundColor: appColor.background,
                title: Text('Details for the shortest route',
                    style: TextStyle(color: appColor.font,
                        fontWeight: FontWeight.bold,
                        fontSize: 20
                    ),
                ),
              automaticallyImplyLeading: false,
            ),
            body: SafeArea(
                child: ListView.builder(
                    itemCount: widgets.length,
                    itemBuilder: (context, index) => widgets[index],
                ),
            ),
        );
    }
}
