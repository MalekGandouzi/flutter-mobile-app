// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:lottie/lottie.dart';

class ChangeName extends StatefulWidget {
  @override
  _ChangeNameState createState() => _ChangeNameState();
}

class _ChangeNameState extends State<ChangeName> {
  final TextEditingController _newNameController = TextEditingController();
  final User? _currentUser = FirebaseAuth.instance.currentUser;
  String _currentName = "Loading name..."; 
  String _currentEmail = "Loading email..."; 

  @override
  void initState() {
    super.initState();
    fetchCurrentUserInfo();
  }

  void fetchCurrentUserInfo() async {
    if (_currentUser != null) {
      try {
        DocumentSnapshot userDoc =
            await FirebaseFirestore.instance.collection('users').doc(_currentUser.uid).get();
        if (userDoc.exists) {
          var data = userDoc.data() as Map<String, dynamic>?;
          if (data != null) {
            setState(() {
              _currentName = data['fullName'] ?? "No name set";
              _currentEmail = _currentUser.email ?? "No email set";
            });
          }
        } else {
          setState(() {
            _currentName = "No user data found";
            _currentEmail = "No user data found";
          });
        }
      } catch (e) {
        setState(() {
          _currentName = "Failed to fetch user data";
          _currentEmail = "Failed to fetch user data";
          print('Error fetching user data: $e');
        });
      }
    } else {
      setState(() {
        _currentName = "User not logged in";
        _currentEmail = "User not logged in";
      });
    }
  }

  void updateUserName() async {
    if (_currentUser != null && _newNameController.text.isNotEmpty) {
      try {
        await FirebaseFirestore.instance.collection('users').doc(_currentUser.uid).update({
          'fullName': _newNameController.text,
        });
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Name updated successfully!")));
       
        _newNameController.clear();
      } catch (e) {
        print('Error updating user name: $e');
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Failed to update name")));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent, 
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFF03224c), 
              Colors.black, 
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Lottie.network(
                'https://lottie.host/a49463b7-51ee-4398-b457-a282ab50b9a0/pzQPIQl5d3.json',
                width: MediaQuery.of(context).size.width, 
                height: 242, 
                fit: BoxFit.cover,
              ),
              SizedBox(height: 20),
              Text('current Name: $_currentName', style: TextStyle(color: Colors.white, fontSize: 18)),
              SizedBox(height: 10),
              Text('Email: $_currentEmail', style: TextStyle(color: Colors.white, fontSize: 18)),
              SizedBox(height: 20),
              TextField(
                controller: _newNameController,
                style: TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: 'New Name',
                  labelStyle: TextStyle(color: Colors.white),
                  enabledBorder: const OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.white),
                  ),
                  focusedBorder: const OutlineInputBorder(
                    borderSide: BorderSide(color: Color(0xFF00FA9A)),
                  ),
                  fillColor: Colors.grey.withOpacity(0.2),
                  filled: true,
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: updateUserName,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 237, 58, 117),
                  disabledBackgroundColor: Colors.black,
                ),
                child: const Text('Save'),
              ),
            ],
         

        ),
      ),
    ),);
  }
}
