// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:bus_flow_dev/widgets/widgets.dart';
import 'package:bus_flow_dev/Screens/screens.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Signup extends StatefulWidget {
  const Signup({Key? key}) : super(key: key);

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool _isLoading = false;
  String _errorMessage = '';

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        LoginBack(),
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: const [
                Color(0xFF03224c), // Dark blue
                Colors.black, // Black
              ],
            ),
          ),
          child: Scaffold(
            backgroundColor: Colors.transparent,
            body: SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.only(top: 100),
                    child: RichText(
                      text: const TextSpan(
                        children: [
                          TextSpan(
                            text: 'Signup to ',
                            style: TextStyle(
                              fontSize: 38,
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 2.3,
                            ),
                          ),
                          TextSpan(
                            text: '\nBusFlow',
                            style: TextStyle(
                              fontSize: 38,
                              color: Color(0xFF00FA9A),
                              fontWeight: FontWeight.w600,
                              letterSpacing: 2.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 30, 20, 0),
                    child: Column(
                      children: [
                        buildTextField('Full Name', false, nameController),
                        const SizedBox(height: 15),
                        buildTextField('Email', false, emailController),
                        const SizedBox(height: 15),
                        buildTextField('Password', true, passwordController),
                        if (_errorMessage.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(top: 10),
                            child: Text(
                              _errorMessage,
                              style: const TextStyle(color: Colors.red, fontSize: 14),
                            ),
                          ),
                        Container(
                          padding: const EdgeInsets.only(top: 20),
                          child: Align(
                            alignment: Alignment.center,
                            child: _isLoading
                                ? const CircularProgressIndicator()
                                : ElevatedButton(
                                    onPressed: () {
                                      if (_isValidEmail(emailController.text)) {
                                        signUpWithEmailPassword();
                                      } else {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          const SnackBar(
                                            content: Text('Please enter a valid email address.'),
                                          ),
                                        );
                                      }
                                    },
                                    style: ElevatedButton.styleFrom(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      backgroundColor: const Color(0xFF00FA9A),
                                      minimumSize: const Size(340, 55),
                                    ),
                                    child: const Text(
                                      'Create Account',
                                      style: TextStyle(color: Colors.white, fontSize: 23),
                                    ),
                                  ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.only(top: 20, right: 00),
                          child: const Text(
                            '--------------------  Or connect with  --------------------',
                            style: TextStyle(
                              fontSize: 17,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.only(top: 28, left: 150),
                          child: Row(
                            children: [
                              
                              Container(
                                child: Image.asset(
                                  "assets/images/google.png",
                                  height: 50,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.only(top: 30, left: 60),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  const Text(
                                    " you already have an account?",
                                    style: TextStyle(
                                      fontSize: 17,
                                      color: Colors.white,
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => const Login(),
                                        ),
                                      );
                                    },
                                    child: const Text(
                                      " login",
                                      style: TextStyle(
                                        fontSize: 18,
                                        color: Color(0xFF00FA9A),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  
  bool _isValidEmail(String email) {
    final RegExp emailRegExp =
        RegExp(r'^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+$', caseSensitive: false);
    return emailRegExp.hasMatch(email);
  }

  Future<void> signUpWithEmailPassword() async {

  if (_isLoading) return;

  
  setState(() {
    _isLoading = true;
    _errorMessage = 'Please wait...';
  });

  try {
    // Create a new user with email and password
    UserCredential userCredential = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(
          email: emailController.text.trim(),
          password: passwordController.text.trim(),
        );

    
    User? user = userCredential.user;
    if (user != null) {
      // Set additional user information in Firestore
      await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
        'fullName': nameController.text.trim(),
        'email': emailController.text.trim(),
      });

      // if the function successed , go to he splash screen . 
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => Splash()));
    }
  } on FirebaseAuthException catch (e) {
    String errorMessage;
    
    switch (e.code) {
      case 'weak-password':
        errorMessage = 'The password provided is too weak.';
        break;
      case 'email-already-in-use':
        errorMessage = 'The account already exists for that email.';
        break;
      default:
        errorMessage = e.message ?? 'An unknown error occurred.';
    }
    // Update state with error message and stop loading
    setState(() {
      _errorMessage = errorMessage;
      _isLoading = false;
    });
  } catch (e) {
    // Handle any other errors that might occur
    setState(() {
      _errorMessage = e.toString();
      _isLoading = false;
    });
  }
}

}
