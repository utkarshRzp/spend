import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class UserProfile extends StatefulWidget {
  const UserProfile({ Key? key }) : super(key: key);

  @override
  _UserProfileState createState() => _UserProfileState();
}

class _UserProfileState extends State<UserProfile> {
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneNoController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController dobController = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    nameController.text = 'Sahil';
    phoneNoController.text = '9650156841';
    emailController.text = 'sahiladhikari11@gmail.com';
    dobController.text = '31/03/2001';
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.of(context).pop();
          },
        )
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Stack(
            children: [
              Container(
                height: screenHeight - 120,
                width: double.infinity,
                // margin: const EdgeInsets.only(top: 0),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(200.0),
                    topRight: Radius.circular(200.0),
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 10,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
              ),
              Positioned(
                bottom: 16,
                left: 16,
                right: 16,
                child: _buildSaveButton(),
              ),

              Positioned(
                top: 40,
                left: 0,
                right: 0,
                child: Center(child: _buildUpdateImageBanner())),

              _buildProfileCards()

            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSaveButton() {
    return Container(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          // Handle profile update
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blueAccent,
          padding: EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8), // Rounded corners
          ),
        ),
        child: Text(
          'Update Profile',
          style: GoogleFonts.abel(
            fontSize: 20,
            color: Colors.white,
            fontWeight: FontWeight.bold
          ),
        ),
      ),
    );
  }

  Widget _buildUpdateImageBanner() {
    return const Stack(
      children: [
        CircleAvatar(
          radius: 60,
          backgroundImage: AssetImage('assets/images/Profile.png'), // Replace with your image path
        ),
        Positioned(
          right: 0,
          bottom: 0,
          child: Icon(Icons.edit_document))
      ],
    );
  }

  Widget _buildProfileCards() {
    return Container(
      margin: const EdgeInsets.only(top: 200),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        children: [
          _buildCustomTextFormField(
            labelText: 'Name',
            isEditable: false,
            controller: nameController
          ),
          SizedBox(height: 16),
          _buildCustomTextFormField(
            labelText: 'Mobile',
            isEditable: false,
            controller: phoneNoController
          ),
          SizedBox(height: 16),
          _buildCustomTextFormField(
            labelText: 'Email',
            isEditable: true,
            controller: emailController,
            trailing: _buildChangeTextButton(),
          ),
          SizedBox(height: 16),
          _buildCustomTextFormField(
            labelText: 'DOB',
            isEditable: false,
            controller: dobController
          ),
        ],
      ),
    );
  }

  Widget _buildChangeTextButton() {
    return  TextButton(
      onPressed: () {
        // Handle change email
      },
      child: Text(
        'CHANGE',
        style: GoogleFonts.lato(
          color: Colors.red,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildCustomTextFormField({
    required String labelText,
    required bool isEditable,
    // required VoidCallback onTap,
    required TextEditingController controller,
    Widget? trailing,
  }) {
    return TextFormField(
        // initialValue: initialValue,
        readOnly: !isEditable,
        controller: controller,
        decoration: InputDecoration(
          labelText: labelText,
          labelStyle: GoogleFonts.lato(
            fontSize: 16,
            color: Colors.grey.shade700,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          suffixIcon: trailing,
          filled: true,
          fillColor: Colors.white70,
        ),
        style: GoogleFonts.lato(
          fontSize: 16,
          color: Colors.black,
        ),
        
      );

  }


}
