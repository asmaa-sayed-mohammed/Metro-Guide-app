import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class Station
{
    final String name;
    final double latitude;
    final double longitude;
    final String line;

    const Station({
        required this.name,
        required this.latitude,
        required this.longitude,
        required this.line,
    });
}

class MetroStations
{
    static const List<Station> stations = [
        Station(name: "helwan", latitude: 29.849009891682833, longitude: 31.334273821020496, line: "Line 1"),
        Station(name: "ain helwan", latitude: 29.862841681782925, longitude: 31.32487540567939, line: "Line 1"),
        Station(name: "helwan university", latitude: 29.86961884045752, longitude: 31.32002399033867, line: "Line 1"),
        Station(name: "wadi hof", latitude: 29.879214113357634, longitude: 31.313182809944912, line: "Line 1"),
        Station(name: "hadayek helwan", latitude: 29.897530750137744, longitude: 31.30436129531022, line: "Line 1"),
        Station(name: "el-masra’a", latitude: 29.906278354646748, longitude: 31.299488978144158, line: "Line 1"),
        Station(name: "tura el-esmant", latitude: 29.926137119661718, longitude: 31.287581951076508, line: "Line 1"),
        Station(name: "kozzika", latitude: 29.936300838323422, longitude: 31.281847422258668, line: "Line 1"),
        Station(name: "tura el-balad", latitude: 29.946916690886106, longitude: 31.27297463572315, line: "Line 1"),
        Station(name: "sakanat el-maadi", latitude: 29.953249506136622, longitude: 31.26302932433, line: "Line 1"),
        Station(name: "maadi", latitude: 29.960309773381713, longitude: 31.257735879909518, line: "Line 1"),
        Station(name: "hadayek el-maadi", latitude: 29.970329195146974, longitude: 31.250517964652325, line: "Line 1"),
        Station(name: "dar el-salam", latitude: 29.982143604660003, longitude: 31.242363286550912, line: "Line 1"),
        Station(name: "el-zahraa", latitude: 29.995532805257245, longitude: 31.23096758786738, line: "Line 1"),
        Station(name: "mar girgis", latitude: 30.00714464766001, longitude: 31.229867081767004, line: "Line 1"),
        Station(name: "el-malek el-saleh", latitude: 30.01778986314776, longitude: 31.23104487809253, line: "Line 1"),
        Station(name: "el-sayeda zeinab", latitude: 30.029523861592732, longitude: 31.235457622253595, line: "Line 1"),
        Station(name: "saad zaghloul", latitude: 30.037165075554306, longitude: 31.23829933388997, line: "Line 1"),
        Station(name: "sadat", latitude: 30.04425518628862, longitude: 31.23443966141674, line: "Line 1"),
        Station(name: "gamal abdel nasser", latitude: 30.053679534960093, longitude: 31.23880366167614, line: "Line 1"),
        Station(name: "ahmed orabi", latitude: 30.056776718215033, longitude: 31.242005920442693, line: "Line 1"),
        Station(name: "al-shohadaa", latitude: 30.061145407167775, longitude: 31.2461441511352, line: "Line 1"),
        Station(name: "ghamra", latitude: 30.069098637285716, longitude: 31.264675808759755, line: "Line 1"),
        Station(name: "el-demerdash", latitude: 30.077492391690058, longitude: 31.277773478109726, line: "Line 1"),
        Station(name: "manshiet el-sadr", latitude: 30.08206411192787, longitude: 31.28753986459869, line: "Line 1"),
        Station(name: "kobri el-qobba", latitude: 30.087359457093317, longitude: 31.294399143152056, line: "Line 1"),
        Station(name: "hammamat el-qobba", latitude: 30.091326122497296, longitude: 31.298969560973646, line: "Line 1"),
        Station(name: "saray el-qobba", latitude: 30.096593629904607, longitude: 31.30403702223539, line: "Line 1"),
        Station(name: "hadayeq el-zaitoun", latitude: 30.10599633735933, longitude: 31.31046720689318, line: "Line 1"),
        Station(name: "helmeyet el-zaitoun", latitude: 30.113346181893387, longitude: 31.314105924139415, line: "Line 1"),
        Station(name: "el-matareyya", latitude: 30.121517261068686, longitude: 31.313974427876637, line: "Line 1"),
        Station(name: "ain shams", latitude: 30.13116952676456, longitude: 31.319107393464094, line: "Line 1"),
        Station(name: "ezbet el-nakhl", latitude: 30.1394803714014, longitude: 31.324513395367113, line: "Line 1"),
        Station(name: "el-marg", latitude: 30.152529518917532, longitude: 31.33521541031065, line: "Line 1"),
        Station(name: "new el-marg", latitude: 30.164477739412018, longitude: 31.338648638238354, line: "Line 1"),
        Station(name: "shubra el-kheima", latitude: 30.124302091634576, longitude: 31.243270705647625, line: "Line 2"),
        Station(name: "el moneeb", latitude: 29.981186373218144, longitude: 31.212370715163132, line: "Line 2"),
        Station(name: "sakyet mekky", latitude: 29.995628531967167, longitude: 31.208672093424624, line: "Line 2"),
        Station(name: "om el masryeen", latitude: 30.005862945364374, longitude: 31.20805046268352, line: "Line 2"),
        Station(name: "giza", latitude: 30.01158136686404, longitude: 31.206692690842022, line: "Line 2"),
        Station(name: "faysal", latitude: 30.017210694912144, longitude: 31.203992251064342, line: "Line 2"),
        Station(name: "cairo university", latitude: 30.017210694912144, longitude: 31.203992251064342, line: "Line 2"),
        Station(name: "el behoos", latitude: 30.035887012995275, longitude: 31.200211529965188, line: "Line 2"),
        Station(name: "dokki", latitude: 30.038583211469568, longitude: 31.21222020689216, line: "Line 2"),
        Station(name: "opera", latitude: 30.042045218855705, longitude: 31.225027679901427, line: "Line 2"),
        Station(name: "nageeb", latitude: 30.045511987379893, longitude: 31.244199851151393, line: "Line 2"),
        Station(name: "attaba", latitude: 30.052517800834348, longitude: 31.246786906916444, line: "Line 2"),
        Station(name: "massara", latitude: 30.071029829496585, longitude: 31.245170837558366, line: "Line 2"),
        Station(name: "rod el farag", latitude: 30.080810869173522, longitude: 31.245004540938996, line: "Line 2"),
        Station(name: "saint theresa", latitude: 30.088072939913545, longitude: 31.245519522293087, line: "Line 2"),
        Station(name: "el khalafawy", latitude: 30.097409905208117, longitude: 31.24584678740117, line: "Line 2"),
        Station(name: "el mezallat", latitude: 30.10427175754396, longitude: 31.245646764606782, line: "Line 2"),
        Station(name: "koleyet el zeraa", latitude: 30.113789348148636, longitude: 31.248664535746425, line: "Line 2"),
        Station(name: "shubra el kheima", latitude: 30.124302091634576, longitude: 31.243270705647625, line: "Line 2"),
        Station(name: "adly mansour", latitude: 30.14704465260117, longitude: 31.42120880409908, line: "Line 3"),
        Station(name: "el haykestep", latitude: 30.14407403150628, longitude: 31.404691635761615, line: "Line 3"),
        Station(name: "omar ibn el khattab", latitude: 30.140525161046337, longitude: 31.394386589698502, line: "Line 3"),
        Station(name: "qubaa", latitude: 30.13492998489047, longitude: 31.384041468332878, line: "Line 3"),
        Station(name: "hesham barakat", latitude: 30.130980106213443, longitude: 31.37298427987309, line: "Line 3"),
        Station(name: "el nozha", latitude: 30.128202666568665, longitude: 31.36023260881947, line: "Line 3"),
        Station(name: "el shams club", latitude: 30.125672999142726, longitude: 31.348892858817443, line: "Line 3"),
        Station(name: "alf maskan", latitude: 30.119147563978622, longitude: 31.340160178144156, line: "Line 3"),
        Station(name: "heliopolis", latitude: 30.108574140928315, longitude: 31.338299635758577, line: "Line 3"),
        Station(name: "haron", latitude: 30.10152315186762, longitude: 31.332932449295946, line: "Line 3"),
        Station(name: "el ahram", latitude: 30.0918134698248, longitude: 31.326385437597835, line: "Line 3"),
        Station(name: "kolleyet el banat", latitude: 30.083474277658464, longitude: 31.328880279197882, line: "Line 3"),
        Station(name: "stadium", latitude: 30.07302755443648, longitude: 31.316942512148955, line: "Line 3"),
        Station(name: "fair zone", latitude: 30.073391626281023, longitude: 31.30099609347928, line: "Line 3"),
        Station(name: "el abassiya", latitude: 30.072073204582658, longitude: 31.28345546642378, line: "Line 3"),
        Station(name: "abdou pasha", latitude: 30.064971349975746, longitude: 31.274798279965182, line: "Line 3"),
        Station(name: "el geish", latitude: 30.061879278252214, longitude: 31.266912585466454, line: "Line 3"),
        Station(name: "bab el shaariya", latitude: 30.054106887805975, longitude: 31.2558940708009, line: "Line 3"),
        Station(name: "maspero", latitude: 30.055722703829318, longitude: 31.24592330233883, line: "Line 3"),
        Station(name: "safaa hegazy", latitude: 30.062315702670947, longitude: 31.223235493952956, line: "Line 3"),
        Station(name: "kit kat", latitude: 30.066540562619483, longitude: 31.21302164197365, line: "Line 3"),
        Station(name: "sudan", latitude: 30.07005810120249, longitude: 31.20468545763443, line: "Line 3"),
        Station(name: "imbaba", latitude: 30.075843379063507, longitude: 31.207410053131138, line: "Line 3"),
        Station(name: "el-bohy", latitude: 30.082112333304156, longitude: 31.210522587778996, line: "Line 3"),
        Station(name: "el-qawmia", latitude: 30.093244017535046, longitude: 31.209142246444216, line: "Line 3"),
        Station(name: "ring road", latitude: 30.096546942033648, longitude: 31.199412245966585, line: "Line 3"),
        Station(name: "rod el farag corr", latitude: 30.102122595094382, longitude: 31.184424462357384, line: "Line 3"),
        Station(name: "tawfikia", latitude: 30.06519870468454, longitude: 31.202345586536207, line: "Line 3"),
        Station(name: "gamet el dowel", latitude: 30.050160286496716, longitude: 31.198994874761496, line: "Line 3"),
        Station(name: "boulak el dakrour", latitude: 30.037575148282873, longitude: 31.1955179807583, line: "Line 3"),
    ];

    Future<Station?> getLocation() async
    {
        bool serviceEnabled;
        LocationPermission permission;

        serviceEnabled = await Geolocator.isLocationServiceEnabled();
        if (!serviceEnabled) 
        {
            Get.snackbar('Error', 'this feature can\'t be available without location');
            return null;
        }

        permission = await Geolocator.checkPermission();
        if (permission == LocationPermission.denied) 
        {
            permission = await Geolocator.requestPermission();
            if (permission == LocationPermission.denied) 
            {
                Get.snackbar('Error', 'this feature can\'t be available without location');
                return null;
            }
        }

        if (permission == LocationPermission.deniedForever) 
        {
            Get.snackbar('Error', 'this feature can\'t be available without location');
            return null;
        }

        final position = await Geolocator.getCurrentPosition();
        final nearest = await placemarkFromCoordinates(position.latitude, position.longitude);
        Get.snackbar('Location', 'now you are in ${nearest.first.street}');
        // final target = Station(latitude: position.latitude, longitude: position.longitude, name: '', line: '');
        return getNearestStationFromCoords(position.longitude, position.latitude);
    }

    Future<Station?> getNearestStationFromAddress(String? address) async
    {
        // 1. Get coordinates from address
        List<Location> locations = await locationFromAddress(address!);
        if (locations.isEmpty) return null;

        final target = locations.first;

        Station? nearest;
        double shortestDistance = double.infinity;

        // 2. Loop over all stations
        for (var station in MetroStations.stations)
        {
            final distance = Geolocator.distanceBetween(
                target.latitude,
                target.longitude,
                station.latitude,
                station.longitude,
            );

            if (distance < shortestDistance) 
            {
                shortestDistance = distance;
                nearest = station;
            }
        }
        if (nearest == null) 
        {
            Get.snackbar('error location', 'we can\'t find the nearest from your location');
            return null;
        }
        else 
        {
            return nearest;
        }

    }

    Station? getNearestStationFromCoords(double long, double lat) 
    {
        Station? nearest;
        double shortestDistance = double.infinity;

        for (var station in MetroStations.stations)
        {
            final distance = Geolocator.distanceBetween(
                lat,
                long,
                station.latitude,
                station.longitude,
            );

            if (distance < shortestDistance) 
            {
                shortestDistance = distance;
                nearest = station;
            }
        }
        return nearest;
    }

}
