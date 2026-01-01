// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';


class NotificationsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.only(top: 80), 
        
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
        // appelle
        child: StreamBuilder(
          stream: FirebaseFirestore.instance.collection('notifications').snapshots(),
          builder: (context, AsyncSnapshot<QuerySnapshot> snapshot) {
            // wait
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator(valueColor: AlwaysStoppedAnimation(Color(0xFF00FA9A))));
            }
            
            if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}', style: const TextStyle(color: Color(0xFF00FA9A))));
            }
           
            if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
              return const Center(child: Text('No notifications available', style: TextStyle(color: Color(0xFF00FA9A))));
            }
            
            return ListView(
              children: snapshot.data!.docs.map((doc) {
                final data = doc.data() as Map<String, dynamic>;
                return NotificationTile(
                  docId: doc.id,
                  title: data['title'] ?? 'Untitled',
                  description: data['description'] ?? 'No description',
                  busNumber: data['busNumber'] ?? 'Unknown',
                );
              }).toList(),
            );
          },
        ),
      ),
    );
  }
}


class NotificationTile extends StatelessWidget {
  final String docId;
  final String title;
  final String description;
  final String busNumber;

  
  const NotificationTile({
    required this.docId,
    required this.title,
    required this.description,
    required this.busNumber,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4, 
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 10), 
      color: Color(0xFF03224c), 
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16), 
        leading: const Icon(Icons.notifications, color: Color(0xFF00FA9A)), 
        title: Text(
          title,
          style: const TextStyle(color: Color(0xFF00FA9A), fontWeight: FontWeight.bold), 
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start, 
          children: [
            Text(
              description,
              style: const TextStyle(color: Colors.white), 
            ),
            const SizedBox(height: 4), 
            Text(
              'Bus Number: $busNumber',
              style: const TextStyle(color: Colors.white), 
            ),
          ],
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red), 
          onPressed: () {
            
            FirebaseFirestore.instance.collection('notifications').doc(docId).delete();
            // Show delete confirmation message 
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('$title deleted')),
            );
          },
        ),
      ),
    );
  }
}
