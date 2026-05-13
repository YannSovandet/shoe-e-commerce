import 'dart:convert';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
   LatLng _initposition = const LatLng(11.5687, 104.8907);
  late GoogleMapController? _controller;
  final Set<Polyline> _polylines = {};
  final LatLng _startLocation = LatLng(11.5687, 104.8907);
  final LatLng _endlocation = LatLng(11.5583, 104.9121);

  @override
  void initState() {
    super.initState();
     _fetchRout();
    // _getCurrentPosition();
  }
  Future<void> _fetchRout() async {
    final apikey = dotenv.get("LOCATIONIQ_API_KEY");
    final String url = "https://us1.locationiq.com/v1/directions/driving/${_startLocation.longitude},${_startLocation.latitude};${_endlocation.longitude},${_endlocation.latitude}?key=$apikey&geometries=polyline";
    try {
      final respones = await http.get(Uri.parse(url));
      if(respones.statusCode == 200){
        String polyline = jsonDecode(respones.body)['routes'][0]['geometry'];
        List<PointLatLng> result = PolylinePoints.decodePolyline(polyline);
        List<LatLng> polylineCoords = result.map((point) => LatLng(point.latitude, point.longitude)).toList();

        setState(() {
          _polylines.add(Polyline(polylineId: PolylineId('route'),color: Colors.blueAccent,width: 10,points: polylineCoords));
        });
        if(_controller != null){
           _controller?.animateCamera(CameraUpdate.newLatLngBounds(LatLngBounds(southwest: LatLng(min(_startLocation.latitude, _endlocation.latitude), min(_startLocation.longitude, _endlocation.longitude)), northeast: LatLng(max(_startLocation.latitude, _endlocation.latitude), max(_startLocation.longitude, _endlocation.longitude))), 50));

        }
       
      }

    }catch(e){
      print("error fetching direction: ${e}");
    }
  }

Future<void> _getCurrentPosition() async {
  bool serviceEnable;
 serviceEnable = await Geolocator.isLocationServiceEnabled();
 if(!serviceEnable){
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Location service is disable")));
 }
 LocationPermission permission;
 permission = await Geolocator.checkPermission();

 if(permission == LocationPermission.denied){
  permission = await Geolocator.requestPermission();
  if(permission == LocationPermission.denied){
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Location is denied")));
    return;
  }
 }
 if(permission == LocationPermission.deniedForever){
   ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Location permistion is permennenly is denied")));
   return;
 }
  Position position = await Geolocator.getCurrentPosition();

  setState(() {
    _initposition = LatLng(position.latitude, position.longitude);
  });

  _controller?.animateCamera(CameraUpdate.newLatLngZoom(_initposition, 18));



}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       backgroundColor: Color(0xfff8f9fb),
        appBar: AppBar(
              automaticallyImplyLeading: false,
              title: Text(
                'Map',
                style: TextStyle(fontSize: 20.sp),
              ),
              backgroundColor: Color(0xfff8f9fb),
              leading: Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Container(
                    padding: EdgeInsets.only(right: 2),
                    height: 40.h,
                    width: 40.w,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle, color: Color(0xfffdfeff)),
                    child: IconButton(
                        onPressed: () {
                          Get.back();
                          FocusScope.of(context).unfocus();
                        },
                        icon: Icon(
                          Icons.arrow_back_ios_new_sharp,
                          size: 18,
                        ))),
              ),
            ),
      body: GoogleMap(
        polylines: _polylines,
        markers: {
         Marker(
            position: _startLocation,
            markerId: const MarkerId("Store"),
            infoWindow: const InfoWindow(title: "G5 Shoe Store"),
            icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
          ),
          // Store Marker 2
          Marker(
            position: _endlocation,
            markerId: const MarkerId("Uers"),
            infoWindow: const InfoWindow(title: "User Location"),
          ),
        },
        myLocationButtonEnabled: true,
        myLocationEnabled: true,
        onMapCreated: (controller) {
          setState(() {
            _controller = controller;
          });
        },
        initialCameraPosition: CameraPosition(
          zoom: 15, 
          target: _initposition
        ),
      ),
    );
  }
}
