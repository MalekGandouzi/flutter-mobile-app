// ignore_for_file: prefer_const_constructors

import 'package:bus_flow_dev/Screens/rate.dart';
import 'package:bus_flow_dev/Screens/screens.dart';
import 'package:bus_flow_dev/screens/profile.dart';
import 'package:flutter/material.dart';

class SidebarPage extends StatelessWidget {
  const SidebarPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.black, // Black
              const Color(0xFF03224c), // Dark blue
            ],
          ),
        ),
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            const UserAccountsDrawerHeader(
              accountName: Text(""),
              accountEmail: Text(""),
              decoration: BoxDecoration(
                color: Color(0xFF03224c),
                image: DecorationImage(
                  image: AssetImage('assets/images/img.jpg'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            _buildDrawerItem(
              icon: Icons.report,
              text: 'Lost and Found',
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const Lost()));
              },
            ),
            const SizedBox(height: 2),
            _buildDrawerItem(
              icon: Icons.contact_phone,
              text: 'Emergency contacts',
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => Contacts()));
              },
            ),
            SizedBox(height: 2),
            _buildDrawerItem(
              icon: Icons.star,
              text: 'Rate us',
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => RatePage()));
              },
            ),
            SizedBox(height: 2),
            _buildDrawerItem(
              icon: Icons.account_circle,
              text: 'Profile',
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const Profile()));
              },
            ),
            SizedBox(height: 50),
            Container(
              padding: EdgeInsets.only(top: 150),
              child: Align(
                alignment: Alignment.center,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => Login()));
                  },
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)
                    ),
                    backgroundColor: Color(0xFF00FA9A),
                    minimumSize: Size(150, 40),
                  ),
                  child: const Text(
                    'LogOut',
                    style: TextStyle(color: Colors.white, fontSize: 23),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem({required IconData icon, required String text, required VoidCallback onTap}) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xFF03224c),
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.white),
        title: Text(text, style: TextStyle(color: Colors.white)),
        trailing: const Icon(Icons.chevron_right, color: Colors.white),
        onTap: onTap,
      ),
    );
  }
}
