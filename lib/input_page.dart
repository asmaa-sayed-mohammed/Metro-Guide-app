import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_location_picker_flutter/map_location_picker_flutter.dart';
import 'package:untitled1/details_page.dart';
import 'colors.dart';
import 'find_routes.dart';
import 'station.dart';
import 'package:string_similarity/string_similarity.dart';


class InputPage extends StatelessWidget
{
    InputPage({super.key});

    final lines = ['line 1', 'line 2', 'line 3', 'none'];

    final line1Stations = Metro.firstLineStations;
    final line2Stations = Metro.secondLineStations;
    final line3Stations = [...Metro.thirdLineStations, ...Metro.thirdLinePart1];
    final allStations = [
        ...Metro.firstLineStations,
        ...Metro.secondLineStations,
        ...Metro.thirdLineStations,
        ...Metro.thirdLinePart1
    ];
    List<String> stations = [];
    final metro = MetroStations();
    final closeColor = Colors.white38.obs;
    final startLine = ''.obs;
    final endLine = ''.obs;
    final startStation = ''.obs;
    final endStation = ''.obs;

    final startEnable = false.obs;
    final endEnable = false.obs;
    final enable1 = false.obs;
    final enable2 = false.obs;
    final showDetailsEnable = false.obs;
    final route = Metro();

    final controller1 = TextEditingController();
    final controller2 = TextEditingController();
    final startLineCont = TextEditingController();
    final endLineCont = TextEditingController();
    final dropStartCont = TextEditingController();
    final dropEndCont = TextEditingController();
    final searchController = TextEditingController();

    String? getClosestStation(String input) {
        input = input.toLowerCase();
        double highestSimilarity = 0;
        String? closest;

        for (var station in allStations) {
            double similarity = station.toLowerCase().similarityTo(input);
            if (similarity > highestSimilarity) {
                highestSimilarity = similarity;
                closest = station;
            }
        }

        // Set a threshold: only accept if similarity > 0.5 (50%)
        if (highestSimilarity > 0.5) return closest;
        return null;
    }

    @override
    Widget build(BuildContext context) 
    {
        final widgets = <Widget>[
            Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                    'Note:\nPlease, if you don\'t know lines choose none',
                    style: TextStyle(color: Colors.red),
                ),
            ),

            // Start line dropdown
            Padding(
                padding: const EdgeInsets.all(8.0),
                child: DropdownMenu<String>(
                    width: double.infinity,
                    hintText: 'choose start line...',
                    enableFilter: true,
                    enableSearch: true,
                    controller: startLineCont,
                    requestFocusOnTap: true,
                    onSelected: (value)
                    {
                        if (value != null) 
                        {
                            startEnable.value = true;
                            startLine.value = value;
                        }
                        else 
                        {
                            value = startLineCont.text;
                        }
                    },
                    dropdownMenuEntries: [
                        for (var item in lines) DropdownMenuEntry(value: item, label: item),
                    ],
                ),
            ),

            // End line dropdown
            Padding(
                padding: const EdgeInsets.all(8.0),
                child: DropdownMenu<String>(
                    width: double.infinity,
                    hintText: 'choose end line...',
                    enableFilter: true,
                    enableSearch: true,
                    controller: endLineCont,
                    requestFocusOnTap: true,
                    onSelected: (value)
                    {
                        if (value != null) 
                        {
                            endEnable.value = true;
                            endLine.value = value;
                        }
                        else 
                        {
                            value = endLineCont.text;
                        }
                    },
                    dropdownMenuEntries: [
                        for (var item in lines) DropdownMenuEntry(value: item, label: item),
                    ],
                ),
            ),

            Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                    'Now, choose your stations',
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: appColor.background,
                    ),
                ),
            ),

            // Start station dropdown
            Obx(()
                {
                    if (startLine.value == 'line 1') 
                    {
                        stations = line1Stations;
                    }
                    else if (startLine.value == 'line 2') 
                    {
                        stations = line2Stations;
                    }
                    else if (startLine.value == 'line 3') 
                    {
                        stations = line3Stations;
                    }
                    else 
                    {
                        stations = allStations;
                    }

                    return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: DropdownMenu<String>(
                          trailingIcon: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: Icon(Icons.location_on_outlined),
                                onPressed: () async {
                                  final nearest = await metro.getLocation();
                                  dropStartCont.text = nearest?.name.toLowerCase() ?? '';
                                  startStation.value = dropStartCont.text;
                                  startLineCont.text = nearest?.line ?? '';
                                  enable1.value = false;
                                  startEnable.value = true;
                                },
                              ),
                              Icon(Icons.arrow_drop_down), // default arrow
                            ],
                          ),
                            width: double.infinity,
                            menuHeight: 400,
                            hintText: 'choose start station...',
                            enabled: startEnable.value,
                            enableFilter: true,
                            enableSearch: true,
                            requestFocusOnTap: true,
                            controller: dropStartCont,
                            onSelected: (value)
                            {
                                startStation.value = value ?? '';
                                dropStartCont.text = value ?? '';
                            },

                            dropdownMenuEntries: [
                                for (var item in stations) DropdownMenuEntry(
                                        value: item, label: item),
                            ],
                        ),
                    );
                }
            ),

            // End station dropdown
            Obx(()
                {
                    List<String> stations;
                    if (endLine.value == 'line 1') 
                    {
                        stations = line1Stations;
                    }
                    else if (endLine.value == 'line 2') 
                    {
                        stations = line2Stations;
                    }
                    else if (endLine.value == 'line 3') 
                    {
                        stations = line3Stations;
                    }
                    else 
                    {
                        stations = allStations;
                    }

                    return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: DropdownMenu<String>(
                            width: double.infinity,
                            menuHeight: 400,
                            hintText: 'choose end station...',
                            enabled: endEnable.value,
                            enableFilter: true,
                            controller: dropEndCont,
                            enableSearch: true,
                            requestFocusOnTap: true,
                            onSelected: (value)
                            {
                                if (value != null) 
                                {
                                    endStation.value = value;
                                    dropEndCont.text = value;
                                }
                                else 
                                {
                                    value = dropEndCont.text;
                                    endStation.value = value;
                                    Get.snackbar('error', value);
                                }
                            },
                            dropdownMenuEntries: [
                                for (var item in stations) DropdownMenuEntry(
                                        value: item, label: item),
                            ],
                        ),
                    );
                }
            ),

            // Show details button
            Padding(
                padding: const EdgeInsets.all(8.0),
                child: SizedBox(
                    width: double.infinity,
                    child: Obx(()
                        {
                            showDetailsEnable.value =
                            startStation.isNotEmpty && endStation.isNotEmpty;
                            return ElevatedButton(
                                onPressed: ()
                                {final startClosest = getClosestStation(startStation.value);
                                final endClosest = getClosestStation(endStation.value);

                                if (startClosest == null || endClosest == null) {
                                    Get.snackbar('Not found', 'One or both stations not recognized. Please check your input.');
                                    return;
                                }else if (startClosest == endClosest)
                                    {
                                        Get.snackbar('Error', 'two stations can\'t be the same');
                                        return;
                                        // there is a conflict in station try another wat
                                    }
                                    else if (!allStations.contains(startClosest) ||
                                        !allStations.contains(endClosest))
                                    {
                                        Get.snackbar('Not found',
                                            'One or 2 stations are not found please choose correct one');
                                        return;
                                    }
                                    else 
                                    {
                                        startStation.value = startClosest;
                                        endStation.value = endClosest;

                                        final result = route.implementMetroApp(startStation.value, endStation.value);
                                        Get.to(DetailsPage(), arguments: result);
                                        dropEndCont.clear();
                                        dropStartCont.clear();
                                        startLineCont.clear();
                                        endLineCont.clear();
                                        controller1.clear();
                                        controller2.clear();
                                        startStation.value = '';
                                        endStation.value = '';
                                        showDetailsEnable.value = false;
                                        startEnable.value = false;
                                        endEnable.value = false;
                                    }
                                },

                                style: ElevatedButton.styleFrom(
                                    backgroundColor: showDetailsEnable.value == true ? appColor
                                            .mainButton : Color.fromARGB(
                                            255, 226, 219, 227),
                                    padding: const EdgeInsets.symmetric(vertical: 14),
                                    shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                    ),
                                ),
                                child: Text(
                                    'Show details',
                                    style: TextStyle(
                                        color: appColor.font,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18,
                                    ),
                                ),
                            );
                        }
                    ),
                ),
            ),

            // Nearest from me
           Divider(),
            // Nearest from end
            Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                    children: [
                        Expanded(
                            child: TextField(
                                controller: controller2,
                                onChanged: (a)
                                {
                                    enable2.value = a
                                        .trim()
                                        .isNotEmpty;
                                    dropEndCont.text = a;

                                },
                                decoration: InputDecoration(
                                    hintText: "Enter destination to find nearest",
                                    border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                    ),
                                    suffixIcon: IconButton(
                                        onPressed: () async
                                        {
                                            LocationResult? result = await Get.to(
                                                MapLocationPicker());
                                            controller2.text = result?.nearBy?.name ?? '';
                                            endStation.value = controller2.text;
                                            enable2.value = true;
                                        },
                                        icon: Icon(Icons.map),
                                    ),
                                ),
                            ),
                        ),
                        const SizedBox(width: 10),
                        SizedBox(
                            width: 140,
                            child: Obx(()
                                {
                                    return ElevatedButton(
                                        onPressed: () async
                                        {
                                            if (controller2.text
                                                .trim()
                                                .isEmpty) 
                                            {
                                                Get.snackbar('Empty text field',
                                                    'Please fill the text field before pressing the button');
                                            }
                                            else 
                                            {
                                                final endNearest =
                                                    await metro.getNearestStationFromAddress(controller2
                                                            .text);
                                                dropEndCont.text = endNearest?.name.toLowerCase() ?? '';
                                                endStation.value = dropEndCont.text;
                                                endLineCont.text = endNearest?.line ?? '';
                                                enable2.value = false;
                                                endEnable.value = true;
                                            }
                                        },
                                        style: ElevatedButton.styleFrom(
                                            backgroundColor: enable2.value == false ? Color.fromARGB(
                                                    255, 226, 219, 227) : appColor
                                                    .mainButton,
                                            padding: const EdgeInsets.symmetric(vertical: 14),
                                            shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(12),
                                            ),
                                        ),
                                        child: Text(
                                            'Nearest from end',
                                            style: TextStyle(
                                                color: appColor.font,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 12,
                                            ),
                                        ),
                                    );
                                }
                            )

                        ),
                    ],
                ),
            ),
        ];

        return Scaffold(
            appBar: AppBar(
                backgroundColor: appColor.background,
                iconTheme: IconThemeData(color: appColor.font, size: 18),
            ),
            body: ListView.builder(
                itemCount: widgets.length,
                itemBuilder: (context, index) => widgets[index],
            ),
        );
    }
}
