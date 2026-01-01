// ignore_for_file: prefer_const_constructors

import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'dart:ui';
import 'package:bus_flow_dev/screens/bus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class Location extends StatefulWidget {
  @override
  _LocationState createState() => _LocationState();
}

class _LocationState extends State<Location> {
  GoogleMapController? mapController;
  LatLng? currentLocation;
  Set<Marker> markers = {};

  List<LatLng> stationCoordinates = [
    LatLng(33.85268, 10.10322),
    LatLng(33.86323, 10.09472),
    LatLng(33.87801, 10.09227),
    LatLng(33.88492, 10.09414),
    LatLng(33.87423, 10.10440),
    LatLng(33.86294, 10.11396),
  ];

  @override
  void initState() {
    super.initState();
    _determinePosition();
    _addStationMarkers();
  }

  Future<void> _determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error('Location permissions are permanently denied, we cannot request permissions.');
    }

    Position position = await Geolocator.getCurrentPosition();
    setState(() {
      currentLocation = LatLng(position.latitude, position.longitude);
      markers.add(Marker(
        markerId: MarkerId('currentLocation'),
        position: currentLocation!,
      ));
    });
  }

  Future<BitmapDescriptor> _getCustomMarker() async {
    final Uint8List markerIcon = await getBytesFromAsset('assets/images/icon.png', 100);
    return BitmapDescriptor.fromBytes(markerIcon);
  }

  Future<Uint8List> getBytesFromAsset(String path, int width) async {
    ByteData data = await rootBundle.load(path);
    ui.Codec codec = await ui.instantiateImageCodec(data.buffer.asUint8List(), targetWidth: width);
    ui.FrameInfo fi = await codec.getNextFrame();
    return (await fi.image.toByteData(format: ui.ImageByteFormat.png))!.buffer.asUint8List();
  }

  void _addStationMarkers() async {
    final BitmapDescriptor customIcon = await _getCustomMarker();
    for (int i = 0; i < stationCoordinates.length; i++) {
      markers.add(Marker(
        markerId: MarkerId('station_$i'),
        position: stationCoordinates[i],
        icon: customIcon,
      ));
    }
    setState(() {});
  }

  void _showDestinationMenu() {
  showDialog(
    context: context,
    barrierDismissible: true,
    barrierColor: Colors.black.withOpacity(0.5),
    builder: (BuildContext context) {
      return BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: AlertDialog(
          backgroundColor: Color(0xFF03224c),
          title: Text('Select your Destination', style: TextStyle(color: Colors.white)),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                ListTile(
                  title: Text('Hospital', style: TextStyle(color: Color(0xFF00FA9A))),
                  onTap: () {
                    Navigator.pop(context);  
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => BusPage(lieuArrivee: 'Hospital'),
                      ),
                    );
                  },
                ),
                ListTile(
                  title: Text('university District', style: TextStyle(color: Color(0xFF00FA9A))),
                  onTap: () {
                    Navigator.pop(context);  
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => BusPage(lieuArrivee: 'university District'),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          currentLocation == null
              ? Center(child: CircularProgressIndicator())
              : GoogleMap(
                  onMapCreated: (GoogleMapController controller) {
                    mapController = controller;
                  },
                  initialCameraPosition: CameraPosition(
                    target: currentLocation!,
                    zoom: 12.0,
                  ),
                  markers: markers,
                ),
          Positioned(
            top: 680,
            right: 70,
            child: FloatingActionButton.extended(
              onPressed: _showDestinationMenu,
              label: Text(
                'Tap to select your Destination',
                style: TextStyle(
                  color: Color(0xFF00FA9A),
                ),
              ),
              icon: Icon(Icons.filter_center_focus_outlined, color: Color(0xFF00FA9A)),
              backgroundColor: Color(0xFF03224c),
            ),
          ),
        ],
      ),
    );
  }
}
