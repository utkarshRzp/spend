import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({ Key? key }) : super(key: key);

  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneNoController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController dobController = TextEditingController();

  @override
  void initState() {
    super.initState();
    phoneNoController.text = '9650156841'; // Set mobile number as fixed
  }

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          'Join Us: Begin Your Journey!',
          style: GoogleFonts.abel(
            color: Colors.black,
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false, // Remove the back button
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
                child: _buildRegisterButton(),
              ),
              Positioned(
                top: 40,
                left: 0,
                right: 0,
                child: Center(child: _buildUpdateImageBanner()),
              ),
              _buildProfileCards(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRegisterButton() {
    return Container(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          // Handle registration
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blueAccent,
          padding: EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8), // Rounded corners
          ),
        ),
        child: Text(
          'Register',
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
          child: Icon(Icons.edit_document),
        ),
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
            isEditable: true,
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
            controller: emailController
          ),
          SizedBox(height: 16),
          _buildDOBField(
            labelText: 'DOB',
            controller: dobController
          ),
        ],
      ),
    );
  }

  Widget _buildCustomTextFormField({
    required String labelText,
    required bool isEditable,
    required TextEditingController controller,
    Widget? trailing,
  }) {
    return TextFormField(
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

  Widget _buildDOBField({
    required String labelText,
    required TextEditingController controller,
  }) {
    return GestureDetector(
      onTap: () async {
        DateTime? pickedDate = await showDatePicker(
          context: context,
          initialDate: DateTime.now(),
          firstDate: DateTime(1900),
          lastDate: DateTime.now(),
        );

        if (pickedDate != null) {
          String formattedDate = _formatDate(pickedDate);
          setState(() {
            controller.text = formattedDate;
          });
        }
      },
      child: AbsorbPointer(
        child: TextFormField(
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
            filled: true,
            fillColor: Colors.white70,
          ),
          style: GoogleFonts.lato(
            fontSize: 16,
            color: Colors.black,
          ),
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    String day = DateFormat('d').format(date);
    String suffix;
    if (day.endsWith('1') && !day.endsWith('11')) {
      suffix = 'st';
    } else if (day.endsWith('2') && !day.endsWith('12')) {
      suffix = 'nd';
    } else if (day.endsWith('3') && !day.endsWith('13')) {
      suffix = 'rd';
    } else {
      suffix = 'th';
    }
    return DateFormat('d').format(date) + suffix + ' ' + DateFormat('MMMM, yyyy').format(date);
  }
}
