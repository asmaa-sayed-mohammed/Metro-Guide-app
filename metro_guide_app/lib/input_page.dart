import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_location_picker_flutter/map_location_picker_flutter.dart';
import 'details_page.dart';
import 'colors.dart';
import 'find_routes.dart';
import 'station.dart';

class InputPage extends StatelessWidget {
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
  final metro = MetroStations();

  final startLine = ''.obs;
  final endLine = ''.obs;
  final startStation = ''.obs;
  final endStation = ''.obs;

  final startEnable = false.obs;
  final endEnable = false.obs;
  final enable1 = false.obs;
  final enable2 = false.obs;

  final route = Metro();

  final controller1 = TextEditingController();
  final controller2 = TextEditingController();
  final startLineCont = TextEditingController();
  final endLineCont = TextEditingController();
  final dropStartCont = TextEditingController();
  final dropEndCont = TextEditingController();
  final searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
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
          onSelected: (value) {
            if (value != null) {
              startEnable.value = true;
              startLine.value = value;
            } else {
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
          onSelected: (value) {
            if (value != null) {
              endEnable.value = true;
              endLine.value = value;
            } else {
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
      Obx(() {
        List<String> stations;
        if (startLine.value == 'line 1') {
          stations = line1Stations;
        } else if (startLine.value == 'line 2') {
          stations = line2Stations;
        } else if (startLine.value == 'line 3') {
          stations = line3Stations;
        } else {
          stations = allStations;
        }

        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: DropdownMenu<String>(
            width: double.infinity,
            menuHeight: 400,
            hintText: 'choose start station...',
            enabled: startEnable.value,
            enableFilter: true,
            enableSearch: true,
            requestFocusOnTap: true,
            controller: dropStartCont,
            onSelected: (value) {
                startStation.value = value ?? '';
                dropStartCont.text = value ?? '';

            },
            dropdownMenuEntries: [
              for (var item in stations) DropdownMenuEntry(value: item, label: item),
            ],
          ),
        );
      }),

      // End station dropdown
      Obx(() {
        List<String> stations;
        if (endLine.value == 'line 1') {
          stations = line1Stations;
        } else if (endLine.value == 'line 2') {
          stations = line2Stations;
        } else if (endLine.value == 'line 3') {
          stations = line3Stations;
        } else {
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
            onSelected: (value) {
              if (value != null) {
                endStation.value = value;
                dropEndCont.text = value;
              } else {
                value = dropEndCont.text;
                endStation.value = value;
                Get.snackbar('error', value);
              }
            },
            dropdownMenuEntries: [
              for (var item in stations) DropdownMenuEntry(value: item, label: item),
            ],
          ),
        );
      }),

      // Show details button
      Obx(() {
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: startStation.value.isNotEmpty && endStation.value.isNotEmpty
                  ? () {
                final start = startStation.value;
                final end = endStation.value;
                if (start.isEmpty || end.isEmpty) {
                  Get.snackbar(
                      'Error', 'Please select both start and end stations');
                  return;
                } else if (start == end) {
                  Get.snackbar('Error', 'two stations can\'t be the same');
                  return;
                } else {
                  final result =
                  route.implementMetroApp(startStation.value, endStation.value);
                  Get.to(DetailsPage(), arguments: result);
                  dropEndCont.clear();
                  dropStartCont.clear();
                  startLineCont.clear();
                  endLineCont.clear();
                  startStation.value = dropStartCont.text;
                  endStation.value = dropEndCont.text;

                }
              } : null,




              style: ElevatedButton.styleFrom(
                backgroundColor: appColor.mainButton,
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
            ),
          ),
        );
      }),

      // Nearest from me
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: controller1,
                onChanged: (a){
                  if(a.isEmpty){
                    enable1.value = a.isNotEmpty;
                  }
                  },
                decoration: InputDecoration(
                  hintText: "Enter location to find nearest",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  suffixIcon: IconButton(
                    onPressed: () async {
                      LocationResult? result = await Get.to(MapLocationPicker());
                      controller1.text = result?.nearBy?.name ?? '';
                    },
                    icon: Icon(Icons.map),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            SizedBox(
              width: 140,
              child: Obx(() {
                return ElevatedButton(
                  onPressed: enable1.value
                      ? () async {
                    final nearest =
                    await metro.getNearestStationFromAddress(controller1.text);
                    dropStartCont.text = nearest?.name.toLowerCase() ?? '';
                    startStation.value = dropStartCont.text;
                    startLineCont.text = nearest?.line ?? '';
                    Get.snackbar('nearest', '$nearest');
                  }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: appColor.mainButton,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    'Nearest from me',
                    style: TextStyle(
                      color: appColor.font,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                );
              }),
            ),
          ],
        ),
      ),

      // Nearest from end
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: controller2,
                onChanged: (a) => enable2.value = true,
                decoration: InputDecoration(
                  hintText: "Enter destination to find nearest",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  suffixIcon: IconButton(
                    onPressed: () async {
                      LocationResult? result = await Get.to(MapLocationPicker());
                      controller2.text = result?.nearBy?.name ?? '';
                    },
                    icon: Icon(Icons.map),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            SizedBox(
              width: 140,
              child: Obx(() {
                return ElevatedButton(
                  onPressed: enable2.value
                      ? () async {
                    final endnearest =
                    await metro.getNearestStationFromAddress(controller2.text);
                    dropEndCont.text = endnearest?.name.toLowerCase() ?? '';
                    endStation.value = dropEndCont.text;
                    endLineCont.text = endnearest?.line ?? '';
                  }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: appColor.mainButton,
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
              }),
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
