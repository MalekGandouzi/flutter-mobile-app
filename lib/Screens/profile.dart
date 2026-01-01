import 'package:bus_flow_dev/Screens/screens.dart';
import 'package:flutter/material.dart';


class Profile extends StatelessWidget {
  const Profile({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Color(0xFF03224c),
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
              ) 
            ),
            
          ),
          _buildDrawerItem(
            icon: Icons.contact_emergency,
            text: 'Full name',
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) =>  ChangeName())); // Make sure you have a Lost screen
            },
          ),
           
          
           SizedBox(height: 2),
          _buildDrawerItem(
            icon: Icons.password,
            text: 'Password',
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) =>  ChangePassword())); // Make sure you have a Rate screen
            },
          ),
          
          
          
         
        ],
      ),
    );
  }
  

  Widget _buildDrawerItem({required IconData icon, required String text, required VoidCallback onTap}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.3), // Background color with opacity
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.white),
        title: Text(text, style: TextStyle(color: Colors.white)),
        trailing: Icon(Icons.chevron_right, color: Colors.white),
        onTap: onTap,
      ),
    );
  }
}