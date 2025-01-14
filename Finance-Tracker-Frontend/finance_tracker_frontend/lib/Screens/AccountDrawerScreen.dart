import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AccountDrawerScreen extends StatefulWidget {
  const AccountDrawerScreen({ Key? key }) : super(key: key);

  @override
  _AccountDrawerScreenState createState() => _AccountDrawerScreenState();
}

class _AccountDrawerScreenState extends State<AccountDrawerScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            children: [
              _buildProfileCard(),
              const SizedBox(height: 50),
              _buildSettingItem(
              icon: Icons.person,
              text: 'Your Profile',
              onTap: () {},
            ),
            _buildSettingItem(
              icon: Icons.receipt,  // Using FontAwesome icon
              text: 'Your Expenses',
              onTap: () {},
            ),
            _buildSettingItem(
              icon: Icons.info_outline,
              text: 'About',
              onTap: () {},
            ),
            _buildSettingItem(
              icon: Icons.settings,
              text: 'Settings',
              onTap: () {},
            ),
            _buildSettingItem(
              icon: Icons.logout,
              text: 'Logout',
              onTap: () {},
              textColor: Colors.red,
              iconColor: Colors.red,
            ),
            ],
          ),
          
        ),
      ),
    );
  }

  Widget _buildProfileCard() {
    return InkWell(
      onTap: (){
        
      },
      child: Container(
        margin: const EdgeInsets.all(8.0),
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: Colors.blue.shade300,
          borderRadius: BorderRadius.circular(16.0),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 2,
              blurRadius: 5,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            const CircleAvatar(
              radius: 40,
              backgroundImage: AssetImage('assets/images/Profile.png'), // Replace with your image path
            ),
            SizedBox(width: 16.0),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Sahil',
                  style: GoogleFonts.lato(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 24,
                  ),
                ),
                Text(
                  'sahiladhikari11@gmail.com',
                  style: GoogleFonts.lato(
                    color: Colors.black,
                    fontSize: 16,
                    fontStyle: FontStyle.italic
                  ),
                ),
                Text(
                  '9650156841',
                  style: GoogleFonts.lato(
                    color: Colors.black,
                    fontSize: 16,
                    fontStyle: FontStyle.italic
                  ),
                ),
                const SizedBox(height: 8.0),
                Row(
                  children: [
                    Text(
                      'View Profile',
                      style: GoogleFonts.lato(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const Icon(
                      Icons.arrow_right   ,
                      color: Colors.black,
                      size: 20,
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingItem({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
    Color textColor = Colors.black,
    Color iconColor = Colors.black,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.0),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ListTile(
        leading: Icon(icon,
          color : iconColor),
        title: Text(text,
          style: GoogleFonts.roboto(
            color: textColor,
            fontWeight: FontWeight.normal,
            fontSize: 18
          ),
        ),
        onTap: onTap,

      ),

    );
  }
}