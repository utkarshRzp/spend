import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:google_fonts/google_fonts.dart';



class OTPScreen extends StatefulWidget {
  const OTPScreen({ Key? key }) : super(key: key);

  @override
  _OTPScreenState createState() => _OTPScreenState();
}

class _OTPScreenState extends State<OTPScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: SafeArea(
        
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            children: [
              _buildAlertTextTop(),
              SizedBox(height: 120,),
              _buildEnterOtpText(),
              SizedBox(height: 50,),
              _buildOtpTextField(),
              SizedBox(height: 60,),
              _buildButton()  
            ],
          ),
        ),
      ),      
    );
  }

  Widget _buildAlertTextTop() {
    return Container(
      padding: EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.green[100],
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: const Row(
        children: [
          Icon(Icons.info_outline, color: Colors.green),
          SizedBox(width: 8.0),
          Expanded(
            child: Text(
              'OTP sent successfully to 9650156841!!!',
              style: TextStyle(color: Colors.green),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEnterOtpText() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text("ENTER OTP", style: GoogleFonts.acme(color: Colors.black, fontSize: 50, ),),
    );
  }
  Widget _buildOtpTextField() {
    return OtpTextField(
        numberOfFields: 4,
        borderWidth: 3,
        borderRadius: BorderRadius.circular(6),
        borderColor: Color(0xFF512DA8),
        fieldWidth: 70,

        //set to true to show as box or false to show as dash
        showFieldAsBox: true, 
        //runs when a code is typed in
        onCodeChanged: (String code) {
            //handle validation or checks here           
        },
        //runs when every textfield is filled
        onSubmit: (String verificationCode){
            // Validate the OTP and move to appropriate screen
            showDialog(
                context: context,
                builder: (context){
                return AlertDialog(
                    title: Text("Verification Code"),
                    content: Text('Code entered is $verificationCode'),
                );
              }
            );
        }, // end onSubmit
    );
  }

  Widget _buildButton() {
    return Container(
      height: 150,
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                // Handle profile update
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                padding: const EdgeInsets.symmetric(vertical: 20),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8), // Rounded corners
                ),
              ),
              child: Text(
                'VERIFY',
                style: GoogleFonts.lato(
                  fontSize: 20,
                  color: Colors.white,
                  fontWeight: FontWeight.bold
                ),
              ),
            ),
          ),
          TextButton(onPressed: (){}, child: Text("Resend OTP?", style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold, fontSize: 18), ))
        ],
      ),
    );
  }
}