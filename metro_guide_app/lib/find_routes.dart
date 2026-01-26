

class Metro{
 static const firstLineStations = [
    'helwan', 'ain helwan', 'helwan university', 'wadi hof', 'hadayek helwan', 'el-masra’a',
    'tura el-esmant', 'kozzika', 'tura el-balad', 'sakanat el-maadi', 'maadi', 'hadayek el-maadi',
    'dar el-salam', 'el-zahraa', 'mar girgis', 'el-malek el-saleh', 'el-sayeda zeinab', 'saad zaghloul',
    'sadat', 'gamal abdel nasser', 'ahmed orabi', 'al-shohadaa', 'ghamra', 'el-demerdash',
    'manshiet el-sadr', 'kobri el-qobba', 'hammamat el-qobba', 'saray el-qobba', 'hadayeq el-zaitoun',
    'helmeyet el-zaitoun', 'el-matareyya', 'ain shams', 'ezbet el-nakhl', 'el-marg', 'new el-marg',
  ];

 static const allStations = ['helwan', 'ain helwan', 'helwan university', 'wadi hof', 'hadayek helwan', 'el-masra’a',
   'tura el-esmant', 'kozzika', 'tura el-balad', 'sakanat el-maadi', 'maadi', 'hadayek el-maadi',
   'dar el-salam', 'el-zahraa', 'mar girgis', 'el-malek el-saleh', 'el-sayeda zeinab', 'saad zaghloul',
   'sadat', 'gamal abdel nasser', 'ahmed orabi', 'al-shohadaa', 'ghamra', 'el-demerdash',
   'manshiet el-sadr', 'kobri el-qobba', 'hammamat el-qobba', 'saray el-qobba', 'hadayeq el-zaitoun',
   'helmeyet el-zaitoun', 'el-matareyya', 'ain shams', 'ezbet el-nakhl', 'el-marg', 'new el-marg', 'shubra el-kheima', 'kolleyyet el-zeraa', 'mezallat', 'khalafawy',
   'st. teresa', 'rod el-farag', 'masarra', 'al-shohadaa', 'attaba',
   'mohamed naguib', 'sadat', 'opera', 'dokki', 'el bohoth', 'cairo university',
   'faisal', 'giza', 'omm el-masryeen', 'sakiat mekky', 'el-mounib', 'cairo university', 'boulak el-dakror', 'gamaet el-dowal', 'wadi el-nile', 'al-tawfikia',
   'kit-kat', 'safaa hijazy', 'maspero', 'gamal abdel nasser', 'attaba', 'bab el-shaaria', 'el-geish',
   'abdou pasha', 'abbassiya', 'fair zone', 'stadium', 'koleyet el-banat', 'al-ahram', 'haroun','heliopolis square',
   'alf masken', 'el-shams club', 'el-nozha', 'hesham barakat', 'qubaa', 'omar ibn el-khattab', 'haykestep', 'adly mansour','rod el-farag corridor', 'ring road', 'al-qawmeyya', 'el-bohy', 'imbaba', 'sudan',];

  static const secondLineStations = [
    'shubra el-kheima', 'kolleyyet el-zeraa', 'mezallat', 'khalafawy',
    'st. teresa', 'rod el-farag', 'masarra', 'al-shohadaa', 'attaba',
    'mohamed naguib', 'sadat', 'opera', 'dokki', 'el bohoth', 'cairo university',
    'faysal', 'giza', 'omm el-masryeen', 'sakiat mekky', 'el moneeb',
  ];

  static const thirdLineStations = [
    'cairo university', 'boulak el-dakror', 'gamaet el-dowal', 'wadi el-nile', 'al-tawfikia',
    'kit-kat', 'safaa hijazy', 'maspero', 'gamal abdel nasser', 'attaba', 'bab el-shaaria', 'el-geish',
    'abdou pasha', 'abbassiya', 'fair zone', 'stadium', 'koleyet el-banat', 'al-ahram', 'haroun','heliopolis square',
    'alf masken', 'el-shams club', 'el-nozha', 'hesham barakat', 'qubaa', 'omar ibn el-khattab', 'haykestep', 'adly mansour',
  ];

  static const thirdLinePart1 = ['rod el-farag corridor', 'ring road', 'al-qawmeyya', 'el-bohy', 'imbaba', 'sudan','kit-kat'];

  static const intersectionStations = [
    'sadat', // line 1 and 2
    'al-shohadaa',  // line 1 and 2
    'attaba',   // line 2 and 3
    'cairo university', // line 2 and 3
    'gamal abdel nasser'  // line 1 and 3
    // kit-kat -> intersection for line 3
  ];

 int calculateFare(int numStations, {String category = 'Public'}) {
   if (category == 'Special Needs') {
     return 5;
   } else if (category == 'Over 60') {
     if (numStations <= 9) return 4;
     if (numStations <= 16) return 5;
     if (numStations <= 23) return 8;
     return 10;
   } else { // Public
     if (numStations <= 9) return 8;
     if (numStations <= 16) return 10;
     if (numStations <= 23) return 15;
     return 20;
   }
 }

 int calculateTime(int numStations){
   int time = numStations * 2;
   return (time);
 }

 int calculateNumOfStations(List<String> route){
   return route.length - 1;
 }

 void printDetails(List<String> station) {
    print('');
    print('========= Route Summary =========');
    print('From     : ${station.first}');
    print('To       : ${station.last}');
    print('=================================');
    print('');

    printStations(station);
  }

  void printStations(List<String> station){
    print('No.  | Station');
    print('------------------------');
    for (int i = 0; i < station.length; i++) {
      if((i + 1) < 10){
        print('${i + 1}   |  ${station[i]}');
      }else{
        print('${i + 1}  |  ${station[i]}');
      }
     }
    print('------------------------\n');
  }

  String printDirection(List<String> line, String start , String end,{String intersection = ''}){
    var direction = '';
    int startIndex = line.indexOf(start);
    int endIndex = line.indexOf(end);
    if(intersection != ''){
      direction = intersection;
    }
    else if(startIndex < endIndex){
      direction = line.last;
    }else{
      direction = line.first;
    }
    return 'your direction is towards -> $direction';
  }

  List<String> getRoute(List<String> line,  String station, String arrival){
    final startIndex = line.indexOf(station);
    final endIndex = line.indexOf(arrival);
    var route = <String>[];
    if (startIndex < endIndex) {
      route = line.sublist(startIndex, endIndex + 1);
    }else if (startIndex > endIndex) {
      route = line.sublist(endIndex, startIndex + 1).reversed.toList();
    }
    return route;
  }

 List<String> handleOneLine(List<String> line, String station, String arrival) {
   var arrivalRoute = <String>[];

   if (station == arrival) {
     print('You inserted the same station.');
   } else {
     arrivalRoute = getRoute(line, station, arrival);
     printDirection(line, station, arrival);
     printDetails(arrivalRoute);
   }

   return arrivalRoute; // returns just the route, not wrapped in a list
 }

 List<List<String>> handleTransferLines(
     List<String> lineA,
     List<String> lineB,
     String start,
     String end,
     List<String> transfers) {

   var minLength = 60;
   var shortestRoute = <String>[];
   var allRoutes = <List<String>>[];

   final originEndLine = lineB;
   final originEnd = end;

   List<String> routePart1 = [];

   if (lineA == thirdLinePart1) {
     routePart1 = handleOneLine(lineA, start, 'kit-kat');
     lineA = thirdLineStations;
     start = 'kit-kat';
   } else if (lineB == thirdLinePart1) {
     lineB = thirdLineStations;
     end = 'kit-kat';
   }

   var count = 0;

   for (var station in transfers) {
     if (!lineA.contains(station) || !lineB.contains(station)) continue;

     count += 1;

     List<String> part1 = getRoute(lineA, start, station);
     List<String> part2 = getRoute(lineB, station, end);
     List<String> lastRoute = [];
     List<String> routePart3 = [];

     if (lineA == thirdLinePart1) {
       lastRoute = [...routePart1, ...part1.skip(1), ...part2.skip(1)];
     } else if (originEndLine == thirdLinePart1) {
       routePart3 = getRoute(thirdLinePart1, 'kit-kat', originEnd);
       lastRoute = [...part1, ...part2.skip(1), ...routePart3.skip(1)];
     } else {
       lastRoute = [...part1, ...part2.skip(1)];
     }

     // Debug prints
     print('\nRoute ${count}:\n');
     print('part1: $part1');
     print('Transfer station: $station');
     print('part2: $part2');
     print('--------------------------------------------------------------------------');

     if (routePart1.isNotEmpty) {
       printDirection(thirdLinePart1, start, 'kit-kat');
       print('then:');
     }
     printDirection(lineA, start, end, intersection: station);
     print('then: ');
     printDirection(lineB, station, end);
     printDetails(lastRoute);
     if (routePart3.isNotEmpty) {
       printDirection(thirdLinePart1, 'kit-kat', originEnd);
     }

     print('------------------------------------------------------\n');

     if (lastRoute.length < minLength) {
       minLength = lastRoute.length;
       shortestRoute = lastRoute;
     }

     allRoutes.add(lastRoute); // store the whole route
   }

   print('The shortest route is:');
   print('Stations: $minLength');
   printStations(shortestRoute);
   allRoutes.insert(0,shortestRoute);
   return allRoutes; // returns all routes as a list of lists
 }


 List<String> handleLine3And3Part1(List<String> lineA, List<String> lineB, String start, String end){
    var part1 = <String>[];
    var part2 = <String>[];
    var finalRoute = <String>[];
    if(lineA == thirdLinePart1 && lineB == thirdLineStations){
      part1 = getRoute(thirdLinePart1, start, 'kit-kat');
      part2 = getRoute(thirdLineStations, 'kit-kat', end);
      finalRoute = [...part1, ...part2.skip(1)];
    }else if(lineA == thirdLineStations && lineB == thirdLinePart1){
      part1 = getRoute(thirdLineStations, start, 'kit-kat');
      part2 = getRoute(thirdLinePart1, 'kit-kat', end);
      finalRoute = [...part1, ...part2.skip(1)];
    }
    printDetails(finalRoute);
    return finalRoute;
  }

  List<String> stationLine(String station){
    if(firstLineStations.contains(station)){
      return firstLineStations;
    }else if(secondLineStations.contains(station)){
      return secondLineStations;
    }else if(thirdLineStations.contains(station)){
      return thirdLineStations;
    }else if(thirdLinePart1.contains(station)){
      return thirdLinePart1;
    }else{
      return [];
    }
  }

  List<List<String>> implementMetroApp(String start, String end){

    if (stationLine(start).isEmpty|| stationLine(end).isEmpty) {
      print('One or both stations are invalid. Please try again.');

    }

    if(start == end){
      print('both stations are the same there is no need for using metro');

    }

    final line1 = stationLine(start);
    final line2 = stationLine(end);

    if(line1 == line2){
      return [handleOneLine(line1, start, end)];
    }else if((line1 == thirdLinePart1 && line2 == thirdLineStations) || (line2 == thirdLinePart1 && line1 == thirdLineStations)){
      return [handleLine3And3Part1(line1, line2, start, end)];
    }
    else{
      return handleTransferLines(line1, line2, start, end, intersectionStations);
    }
  }

}