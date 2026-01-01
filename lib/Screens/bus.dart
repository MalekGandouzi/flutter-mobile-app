import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:bus_flow_dev/screens/bus_tracker.dart';

void main() {
  runApp(BusPage(lieuArrivee: ''));
}

class BusPage extends StatelessWidget {
  final String lieuArrivee;

  BusPage({required this.lieuArrivee});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: BusRoutesScreen(lieuArrivee: lieuArrivee),  // Passer lieuArrivee ici
      debugShowCheckedModeBanner: false,
    );
  }
}

class BusRoutesScreen extends StatelessWidget {
  final String lieuArrivee;

  BusRoutesScreen({required this.lieuArrivee});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        width: double.infinity,
        height: MediaQuery.of(context).size.height,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF03224c), Color(0xFF03224c)],
          ),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              children: [
                SizedBox(height: 50),
                Text(
                  '      Recommended routes ',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.tealAccent),
                ),
                SizedBox(height: 20), 
                FutureBuilder<QuerySnapshot<Map<String, dynamic>>>(
                  future: FirebaseFirestore.instance
                          .collection('itineraire')
                          .where('lieuArrivee', isEqualTo: lieuArrivee)
                          .get(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return CircularProgressIndicator();
                    } else if (snapshot.hasError) {
                      return Text('Error: ${snapshot.error}');
                    } else {
                      return Column(
                        children: snapshot.data!.docs.map((doc) {
                          return FutureBuilder<QuerySnapshot<Map<String, dynamic>>>(
                            future: doc.reference.collection('bus').get(),
                            builder: (context, busSnapshot) {
                              if (busSnapshot.connectionState == ConnectionState.waiting) {
                                return CircularProgressIndicator();
                              } else if (busSnapshot.hasError) {
                                return Text('Error: ${busSnapshot.error}');
                              } else {
                                return Column(
                                  children: busSnapshot.data!.docs.map((busDoc) {
                                    var busDetails = busDoc.data();
                                    return BusRouteTile(
                                      docId: busDoc.id,
                                      numero: busDetails['numero']?.toString() ?? 'Not found',
                                      horaire: busDetails['horaire'] ?? 'Not found',
                                      description: busDetails['description'] ?? 'Not found',
                                    );
                                  }).toList(),
                                );
                              }
                            },
                          );
                        }).toList(),
                      );
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}








class BusRouteTile extends StatelessWidget {
  final String docId;
  final String numero;
  final String horaire;
  final String description;

  const BusRouteTile({
    required this.docId,
    required this.numero,
    required this.horaire,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
          child: Container(
            color: Color.fromARGB(255, 1, 0, 47),
            child: Padding(
              padding: EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.bus_alert, color: Colors.white, size: 30),
                      SizedBox(width: 10),
                      Text(numero, style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  SizedBox(height: 12),
                  Row(
                    children: [
                      Icon(Icons.access_time, color: Colors.white, size: 30),
                      SizedBox(width: 6),
                      Text(horaire, style: TextStyle(color: Colors.white, fontSize: 24)),
                    ],
                  ),
                  SizedBox(height: 8),
                  Text(description, style: TextStyle(color: Colors.white, fontSize: 24)),
                  SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerRight,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => BusTracker(),
                          ),
                        );
                      },
                      child: Text('Track the bus'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF00FA9A),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}