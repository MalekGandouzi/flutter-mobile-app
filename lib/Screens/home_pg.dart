import 'dart:ui';
import 'package:bus_flow_dev/Screens/bus.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:bus_flow_dev/screens/notifications.dart';
import 'package:bus_flow_dev/screens/time.dart';
import 'package:bus_flow_dev/screens/menu.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(); 
  runApp(MyApp()); 
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomePage(), 
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0; 
  int _notificationsCount = 0; 
  final List<Widget> _pages = [
    HomeContent(), 
    Time(), 
    NotificationsPage(), 
    SidebarPage(), 
  ];

  @override
  void initState() {
    super.initState();
    _fetchNotificationsCount(); 
  }

  void _fetchNotificationsCount() {
    FirebaseFirestore.instance.collection('notifications').snapshots().listen((snapshot) {
      setState(() {
        _notificationsCount = snapshot.docs.length;
      });
    });
  }

  void _resetNotificationsCount() {
    setState(() {
      _notificationsCount = 0;
    });
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
      if (index == 2) {
        _resetNotificationsCount();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF03224c), 
      body: Stack(
        children: [
          if (_selectedIndex == 0) GoogleMapBackground(),
          IndexedStack(
            index: _selectedIndex, 
            children: _pages,
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Color(0xFF03224c),
        selectedItemColor: Color(0xFF00FA9A),
        unselectedItemColor: Colors.white,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.timer),
            label: 'Times',
          ),
          BottomNavigationBarItem(
            icon: Stack(
              children: [
                Icon(Icons.notifications),
                if (_notificationsCount > 0)
                  Positioned(
                    right: 0,
                    child: Container(
                      padding: EdgeInsets.all(1),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      constraints: BoxConstraints(
                        minWidth: 12,
                        minHeight: 12,
                      ),
                      child: Text(
                        '$_notificationsCount',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 8,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
              ],
            ),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu),
            label: 'Menu',
          ),
        ],
      ),
    );
  }
}

class HomeContent extends StatefulWidget {
  @override
  _HomeContentState createState() => _HomeContentState();
}

class _HomeContentState extends State<HomeContent> {
  GoogleMapController? mapController;

  @override
  void initState() {
    super.initState();
  }

  // selected button 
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
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF03224c), Colors.black],
          ),
        ),
        child: Stack(
          children: [
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text('Welcome ', style: TextStyle(fontSize: 24, color: Colors.white, fontWeight: FontWeight.bold)),
                ),
                Expanded(
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: 15),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white, width: 2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: GoogleMap(
                      onMapCreated: (controller) {
                        mapController = controller;
                      },
                      initialCameraPosition: CameraPosition(
                        target: LatLng(33.85268, 10.10322),
                        zoom: 12,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text('Explore the map to find bus stations.',
                      style: TextStyle(fontSize: 20, color: Colors.white)),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 90),
                  child: Text('Explore the map to find bus location.',
                      style: TextStyle(fontSize: 20, color: Colors.white)),
                ),
              ],
            ),
            Positioned(
              right: 60,
              bottom: MediaQuery.of(context).size.height / 40 - 6,
              child: FloatingActionButton.extended(
                onPressed: _showDestinationMenu,
                label: Text(
                  "Tap to get your destination",
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xFF00FA9A)
                  )
                ),
                icon: Icon(
                  Icons.location_searching,
                  color: Color(0xFF00FA9A)
                ),
                backgroundColor: Color(0xFF03224c),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class GoogleMapBackground extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GoogleMap(
      initialCameraPosition: const CameraPosition(
        target: LatLng(36.806496, 10.181532),
        zoom: 12.0,
      ),
      myLocationEnabled: true,
      myLocationButtonEnabled: false,
      zoomControlsEnabled: false,
      mapToolbarEnabled: false,
    );
  }
}
