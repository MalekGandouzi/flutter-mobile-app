// Importing necessary Flutter packages for Material Design, Google Maps, Firebase, permission handling, and geolocation.
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:geolocator/geolocator.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();  
  await Firebase.initializeApp();  
  runApp(MyApp());  
}


class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bus Tracker',  
      home: BusTracker(),  
      debugShowCheckedModeBanner: false,  
    );
  }
}


class BusTracker extends StatefulWidget {
  @override
  _BusTrackerState createState() => _BusTrackerState();
}


class _BusTrackerState extends State<BusTracker> {
  final DatabaseReference _databaseReference = FirebaseDatabase.instance.ref();  
  late GoogleMapController mapController;  
  final LatLng _initialPosition = LatLng(36.4219999, 10.5626622);  
  Set<Marker> markers = {};  
  BitmapDescriptor? busIcon;  
  LatLng? currentBusPosition;  

  @override
  void initState() {
    super.initState();
    _handleLocationPermission();  
    _loadCustomIcons();  
  }

  void _onMapCreated(GoogleMapController controller) {
    mapController = controller;
    _updatePosition();  
    _loadStationMarkers();  
  }

  
  Future<void> _loadCustomIcons() async {
   
  }

  //  location permission
  Future<void> _handleLocationPermission() async {
    var status = await Permission.locationWhenInUse.status;
    if (status.isDenied) {
      status = await Permission.locationWhenInUse.request();
      if (status.isGranted) {
        _getCurrentLocation();  // Get current user location 
      }
    } else if (status.isGranted) {
      _getCurrentLocation();  // Get current user location 
    } else if (status.isPermanentlyDenied) {
      openAppSettings();  // Open app settings 
    }
  }

  // Gets the current location of the user
  void _getCurrentLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return;  // Return if location services are not enabled.
    }

    Position position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
    setState(() {
      markers.add(Marker(
        markerId: MarkerId('user_position'),
        position: LatLng(position.latitude, position.longitude),
        infoWindow: InfoWindow(
            title: 'Your Location',
            snippet: 'Your current location'
        ),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
      ));
      mapController.animateCamera(CameraUpdate.newLatLng(LatLng(position.latitude, position.longitude)));
    });
  }

  // bus position updates 
  void _updatePosition() {
    _databaseReference.child('gps/coordinates').onValue.listen((event) {
      final data = event.snapshot.value as Map<dynamic, dynamic>?;
      if (data != null) {
        final double lat = double.parse(data['latitude'].toString());
        final double lng = double.parse(data['longitude'].toString());
        currentBusPosition = LatLng(lat, lng);
        setState(() {
          markers.removeWhere((marker) => marker.markerId == MarkerId('bus'));
          markers.add(Marker(
            markerId: MarkerId('bus'),
            position: LatLng(lat, lng),
            infoWindow: InfoWindow(
              title: 'Bus Location',
              snippet: 'Current bus position',
            ),
            icon: busIcon ?? BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
          ));
          _updateStationMarkers();
        });
        mapController.animateCamera(CameraUpdate.newLatLng(LatLng(lat, lng)));
      }
    });
  }

  
  void _loadStationMarkers() {
    final List<LatLng> stationCoordinates = [
      LatLng(33.85268, 10.10322),
      LatLng(33.86323, 10.09472),
      LatLng(33.87801, 10.09227),
      LatLng(33.88492, 10.09414),
      LatLng(33.87423, 10.10440),
      LatLng(33.86294, 10.11396),
    ];

    stationCoordinates.forEach((coordinate) {
      markers.add(Marker(
        markerId: MarkerId('${coordinate.latitude}_${coordinate.longitude}'),
        position: coordinate,
        infoWindow: InfoWindow(
          title: 'Station Location',
          snippet: 'Calculating distance...',
        ),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
      ));
    });
    _updateStationMarkers();  
    setState(() {});
  }

  
  void _updateStationMarkers() {
    if (currentBusPosition == null) return;  // Do nothing if bus position is not known.
    markers.removeWhere((m) => m.markerId.value.contains('_'));
    final List<LatLng> stationCoordinates = [
      LatLng(33.85268, 10.10322),
      LatLng(33.86323, 10.09472),
      LatLng(33.87801, 10.09227),
      LatLng(33.88492, 10.09414),
      LatLng(33.87423, 10.10440),
      LatLng(33.86294, 10.11396),
    ];
     // distance calcul
    stationCoordinates.forEach((coordinate) {
      final double distance = Geolocator.distanceBetween(
        currentBusPosition!.latitude, 
        currentBusPosition!.longitude,
        coordinate.latitude,
        coordinate.longitude
      ) / 1000; 

      markers.add(Marker(
        markerId: MarkerId('${coordinate.latitude}_${coordinate.longitude}'),
        position: coordinate,
        infoWindow: InfoWindow(
          title: 'Station Location',
          snippet: 'Distance: ${distance.toStringAsFixed(2)} km',
        ),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
      ));
    });
    setState(() {});
  }

  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: GoogleMap(
        onMapCreated: _onMapCreated,  
        initialCameraPosition: CameraPosition(target: _initialPosition, zoom: 15.0),  
        markers: markers,  
      ),
    );
  }
}
