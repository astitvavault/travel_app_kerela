import 'package:flutter/material.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import '../ui_helper/app_routes.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

          Positioned.fill(
            child: Image.asset(
              "assets/Ashtamudi lake, Kerala.jpg",
              fit: BoxFit.cover,
            ),
          ),
          // Gradient overlay
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color.fromRGBO(0, 0, 0, 0.3), // top
                    Color.fromRGBO(0, 0, 0, 1), // bottom
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ),
          // Content column
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Spacer(flex: 13), // pushes content down partially
                  Text(
                    "Get ready to explore",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    '"God\'s Own Country"',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 35,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 35),
                  // TextField(
                  //   keyboardType: TextInputType.phone,
                  //   style: TextStyle(color: Colors.white, fontSize: 18),
                  //   decoration: InputDecoration(
                  //     hintText: "Enter Mobile Number",
                  //     hintStyle: TextStyle(color: Colors.white70),
                  //     enabledBorder: OutlineInputBorder(
                  //       borderRadius: BorderRadius.circular(20),
                  //       borderSide: BorderSide(
                  //           color: Colors.white, width: 1.5),
                  //     ),
                  //     focusedBorder: OutlineInputBorder(
                  //       borderRadius: BorderRadius.circular(16),
                  //       borderSide:
                  //       BorderSide(color: Colors.white, width: 1),
                  //     ),
                  //   ),
                  // ),
                  IntlPhoneField(
                    decoration: InputDecoration(
                      hintText: 'Enter phone number',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                    initialCountryCode: 'IN',
                    dropdownTextStyle: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                    onChanged: (phone) {
                      print(phone.completeNumber);
                    },
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, AppRoutes.otpPage);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 60, vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: Text(
                      "Get OTP",
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black),
                    ),
                  ),
                  Spacer(flex: 3), // leaves bottom space
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
