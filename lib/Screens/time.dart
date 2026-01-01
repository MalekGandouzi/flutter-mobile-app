// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';


class Time extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.black, 
              const Color(0xFF03224c), 
            ],
          ),
        ),
        child: Center(
          
          child: Padding(
            padding: const EdgeInsets.all(16.0),
           
            child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
              stream: FirebaseFirestore.instance.collection('itineraire').snapshots(),
              builder: (context, snapshot) {
                // conditions
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                
                } else if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                
                } else if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return Center(child: Text('No itineraries found'));
                } else {
                  //categories
                  Map<String, List<Map<String, dynamic>>> categories = {};
                  List<Future<void>> futures = [];
                  for (var doc in snapshot.data!.docs) {
                    String category = doc['categorie'];
                    categories.putIfAbsent(category, () => []);
                    futures.add(FirebaseFirestore.instance
                        .collection('itineraire')
                        .doc(doc.id)
                        .collection('bus')
                        .get()
                        .then((busSnapshot) {
                      for (var busDoc in busSnapshot.docs) {
                        Map<String, dynamic> data = busDoc.data();
                        data.addAll(doc.data());
                        categories[category]!.add(data);
                      }
                    }));
                  }

                  
                  return FutureBuilder(
                    future: Future.wait(futures),
                    builder: (context, futureSnapshot) {
                      if (futureSnapshot.connectionState == ConnectionState.waiting) {
                        return Center(child: CircularProgressIndicator());
                      } else if (futureSnapshot.hasError) {
                        return Center(child: Text('Error: ${futureSnapshot.error}'));
                      } else {
                        List<Widget> tables = [];
                        
                        categories.forEach((category, data) {
                          tables.add(_buildTable(category, data));
                        });

                        
                        return SingleChildScrollView(
                          child: Column(
                            children: tables,
                          ),
                        );
                      }
                    },
                  );
                }
              },
            ),
          ),
        ),
      ),
    );
  }

  // Build a  table for each category 
  Widget _buildTable(String category, List<Map<String, dynamic>> data) {
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10.0),
          child: Text(
            category,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
              color: Color(0xFF00FA9A), 
            ),
          ),
        ),
        
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DataTable(
            columnSpacing: 20,
            dataRowColor: MaterialStateColor.resolveWith((states) => Colors.white.withOpacity(1)),
            
            columns: [
              DataColumn(label: Text('Departure', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white))),
              DataColumn(label: Text('Arrival', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white))),
              DataColumn(label: Text('Horaire', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white))),
              DataColumn(label: Text('Number', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white))),
            ],
            
            rows: data.map((doc) {
              return DataRow(
                cells: [
                  DataCell(Text((doc['lieuDepart'] ?? '').toString(), style: TextStyle(color: Colors.black))),
                  DataCell(Text((doc['lieuArrivee'] ?? '').toString(), style: TextStyle(color: Colors.black))),
                  DataCell(Text((doc['horaire'] ?? '').toString(), style: TextStyle(color: Colors.black))),
                  DataCell(Text((doc['numero'] ?? '').toString(), style: TextStyle(color: Colors.black))),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
