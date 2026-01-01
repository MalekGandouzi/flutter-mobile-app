// ignore_for_file: prefer_const_constructors

import 'dart:io'; 
import 'package:bus_flow_dev/Screens/lost_&_found.dart';
import 'package:flutter/material.dart'; 
import 'package:image_picker/image_picker.dart'; 
import 'package:firebase_storage/firebase_storage.dart'; 
import 'package:cloud_firestore/cloud_firestore.dart'; 
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/services.dart'; 

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); 
  await Firebase.initializeApp(); 
  runApp(MyApp()); 
}


class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Lost and Found', 
      home: LostPlusPage(), 
    );
  }
}


class LostPlusPage extends StatefulWidget {
  const LostPlusPage({Key? key}) : super(key: key);

  @override
  State<LostPlusPage> createState() => _LostPlusPageState();
}

class _LostPlusPageState extends State<LostPlusPage> {
  
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _itineraireController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _contactController = TextEditingController();
  File? _image; 
  final picker = ImagePicker(); 
  bool _isDialogOpen = false; 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: Container(
          
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF03224c), Colors.black],
            ),
          ),
          child: Stack(
            children: [
              SingleChildScrollView( 
                child: Column(
                  children: [
                    const SizedBox(height: 100),
                    buildTitle(), 
                    const SizedBox(height: 30),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        children: [
                           buildTextField(' itineraire', _itineraireController),
                          const SizedBox(height: 15),
                          buildTextField('What did you lose?', _titleController),
                          const SizedBox(height: 15),
                          buildTextField('Description', _descriptionController),
                          const SizedBox(height: 15),
                          buildTextField('Enter your phone number', _contactController, isPhoneNumber: true),
                          const SizedBox(height: 20),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                _isDialogOpen = true;
                              });
                              pickImage(); 
                            },
                            child: Container(
                              height: 200,
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey.shade400),
                                borderRadius: BorderRadius.circular(8),
                                color: Colors.white,
                              ),
                              alignment: Alignment.center,
                              child: _image != null
                                  ? ClipRRect(
                                      borderRadius: BorderRadius.circular(8),
                                      child: Image.file(_image!, fit: BoxFit.cover),
                                    )
                                  : Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(Icons.camera_alt, color: Colors.black, size: 40),
                                        Text('Tap to select image', style: TextStyle(color: Colors.black)),
                                      ],
                                    ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          ElevatedButton(
                            onPressed: () => saveLostItem(), // Calls method to save lost item.
                            style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                              backgroundColor: const Color(0xFF00FA9A),
                              minimumSize: const Size(150, 40),
                            ),
                            child: const Text('Save', style: TextStyle(color: Colors.white, fontSize: 23)),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              if (_isDialogOpen)
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _isDialogOpen = false;
                    });
                  },
                  child: Container(
                    color: Colors.black.withOpacity(0.3),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  
  Widget buildTitle() {
    return Center(
      child: RichText(
        text: const TextSpan(
          children: [
            TextSpan(
              text: 'Lost ',
              style: TextStyle(
                fontSize: 38,
                color: Colors.white,
              ),
            ),
            TextSpan(
              text: '& Found',
              style: TextStyle(
                fontSize: 38,
                color: Color(0xFF00FA9A),
              ),
            ),
          ],
        ),
      ),
    );
  }

  
  Widget buildTextField(String hintText, TextEditingController controller, {bool isPhoneNumber = false}) {
    return TextField(
      controller: controller,
      // phone number should be just numbers 
      keyboardType: isPhoneNumber ? TextInputType.number : TextInputType.text,
      inputFormatters: isPhoneNumber
          ? <TextInputFormatter>[
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(8),
            ]
          : null,
      decoration: InputDecoration(
        fillColor: Colors.white,
        filled: true,
        hintText: hintText,
        hintStyle: const TextStyle(color: Colors.grey),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  
  Future pickImage() async {
    final pickedFile = await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Choose option'),
        backgroundColor: Colors.white,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.camera),
              title: const Text('Camera'),
              onTap: () async {
                final pickedImage = await picker.pickImage(source: ImageSource.camera);
                Navigator.of(context).pop(pickedImage);
              },
            ),
            ListTile(
              leading: const Icon(Icons.image),
              title: const Text('Gallery'),
              onTap: () async {
                final pickedImage = await picker.pickImage(source: ImageSource.gallery);
                Navigator.of(context).pop(pickedImage);
              },
            ),
          ],
        ),
      ),
    );

    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  Future saveLostItem() async {
    if (_image == null || _titleController.text.isEmpty || _descriptionController.text.isEmpty || _contactController.text.isEmpty) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Missing Information'),
          content: const Text('Please ensure all fields are filled and an image is selected.'),
        ),
      );
      return;
    }

    try {
      final ref = FirebaseStorage.instance
          .ref()
          .child('lost_items')
          .child('${DateTime.now().millisecondsSinceEpoch}.png');
      await ref.putFile(_image!);
      final url = await ref.getDownloadURL();

      await FirebaseFirestore.instance.collection('lost').add({
        'title': _titleController.text.trim(),
        'description': _descriptionController.text.trim(),
        'contact': _contactController.text.trim(),
        'imageURL': url,
      });

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const LostAndFound(),
        ),
      );

      _titleController.clear();
      _descriptionController.clear();
      _contactController.clear();
      setState(() => _image = null);

      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Item Saved'),
          content: const Text('Your lost item has been saved successfully.'),
        ),
      );
    } catch (e) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Error'),
          content: Text('Failed to save the item. Please try again. Error: $e'),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }
}
