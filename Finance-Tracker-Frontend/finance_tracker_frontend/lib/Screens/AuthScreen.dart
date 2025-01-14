import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';


class AuthScreen extends StatefulWidget {
  const AuthScreen({ Key? key }) : super(key: key);

  @override
  _AuthScreenState createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  TextEditingController phoneNoController = TextEditingController();
  bool isSendOtpButtonEnabled = false;

  @override
  void initState() {
    phoneNoController.addListener(() {
      if (phoneNoController.text.trim().length == 10 ||
          RegExp(r'^[6-9]\d{9}$').hasMatch(phoneNoController.text.trim())) {
        setState(() {
          isSendOtpButtonEnabled = true;
        });
      } else {
        setState(() {
          isSendOtpButtonEnabled = false;
        });
      }
    });
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildHeaderContainer(),
              _buildImageBanner(),
              _buildLoginFormContainer(),
              _buildSignUpComponent(),
              _builderSignUpTrailer(),
            ],
          )
          
        ),
      ),
    );
    
  }

  Widget _buildHeaderContainer() {
    return Container(
      height: 100,
      margin: EdgeInsets.only(bottom: 10),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Hello,", style: TextStyle(color: Colors.black, fontSize: 40, fontWeight: FontWeight.bold),),
          Text("Welcome Back", style: TextStyle(color: Colors.grey, fontSize: 30, fontWeight: FontWeight.w400),)
        ],
      ),
    );
  }

  Widget _buildImageBanner() {
    return Container(
      decoration: BoxDecoration(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(30.0),
        topRight: Radius.circular(30.0),
        bottomLeft: Radius.circular(30.0),
        bottomRight: Radius.circular(30.0),
      ),
      // Optionally add a border or shadow
      border: Border.all(
        color: Colors.blueGrey,
        width: 2,
      ),
      boxShadow: const [
        BoxShadow(
          color: Colors.black38,
          blurRadius: 10.0,
          spreadRadius: 2.0,
          offset: Offset(1.0, 1.0),
        ),
      ],
    ),
      margin: EdgeInsets.only(bottom: 40),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(30.0),
        topRight: Radius.circular(30.0),
        bottomLeft: Radius.circular(10.0),
        bottomRight: Radius.circular(10.0),
      ),
        child: Image.asset('assets/images/Money-PNG-Photo.png')));
  }

  Widget _buildLoginFormContainer() {
    return Container(
      height: 200,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildPhoneTextForm(),
          _buildLoginButton(),
          
        ],
      ),
    );
  }

  Widget _buildPhoneTextForm() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: TextFormField(
        controller: phoneNoController,
        decoration: InputDecoration(
          labelText: 'Phone',
        labelStyle: GoogleFonts.lato(
          fontSize: 16,
          color: Colors.grey.shade700,
        ),
          prefixIcon: const Icon(Icons.phone_android),
          hintText: 'Enter Phone Number',
          hintStyle: const TextStyle(
            fontFamily: 'Lexend Deca',
            color: Color(0xFF95A1AC),
            fontSize: 20,
            fontWeight: FontWeight.normal,
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(
              color: Colors.black26,
              width: 1,
            
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: Colors.blue.shade700,
              width: 1,
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          errorMaxLines: 1,
          errorStyle: const TextStyle(fontSize: 10),
          focusedErrorBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: Colors.red.shade700,
              width: 1,
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          filled: true,
          fillColor: Colors.blueGrey.shade100,
          contentPadding:
              const EdgeInsetsDirectional.fromSTEB(12, 20, 12, 20),
        ),
        validator: (value) {
          if (value!.isEmpty ||
              !RegExp(r'^[6-9]\d{9}$').hasMatch(value)) {
            return "Enter Correct Contact Number";
          } else {
            return null;
          }
        },
        keyboardType: TextInputType.phone,
        onFieldSubmitted: (value) {
          FocusScope.of(context).unfocus();
        },
      
      ),
    );
  }

  Widget _buildLoginButton() {
    return Container(
      width: double.infinity,
      height: 50,
      // margin: EdgeInsets.symmetric(horizontal: 8),
      child: ElevatedButton(
        onPressed: () {
          // Your onPressed code here
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue.shade300,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0), // No rounded corners
          ),
        ),
        child: Text('SEND OTP', style: TextStyle(color: Colors.white, fontSize: 18),),
      ),
    );
  }

  Widget _buildSignUpComponent() {
    return Container(
      height: 150,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'OR CONTINUE WITH',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: Icon(Icons.access_alarm),
                iconSize: 40,
                onPressed: () {
                  // Handle Google Sign-In
                },
              ),
              SizedBox(width: 20),
              IconButton(
                icon: Icon(Icons.email, size: 40),
                onPressed: () {
                  // Handle Email Sign-In
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
  Widget _builderSignUpTrailer() {
    return Container(
      height: 100,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text("Don't Have An Account?", style: TextStyle(fontSize: 20),),
          TextButton(onPressed: (){},
           child: const Text("Sign up", style: TextStyle(fontWeight: FontWeight.bold, fontSize : 18, color: Colors.purple),))
        ],
      ),
    );
  }



}