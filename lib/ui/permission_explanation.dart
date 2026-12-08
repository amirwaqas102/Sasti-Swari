import 'package:flutter/material.dart';
import '../themes/app_colors.dart';

class PermissionExplanationScreen extends StatelessWidget {
  final VoidCallback onContinue;

  const PermissionExplanationScreen({Key? key, required this.onContinue}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 70),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                          "Device Location",
                          style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                              color: Colors.black),
                          textAlign: TextAlign.center,
                        ),
                      const SizedBox(height: 10),
                      Center(
                        child: Image.asset(
                          "assets/images/lei.jpg",
                          height: 150,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        "Application requires your device's location to make you available in your area to provide different services with tracking facilities. "
                            "The location will be fetched even if the application is put in background.\n"
                            "Application needs location access to be set to 'Precise' OR 'Allow all the time' to provide a tracking facility.\n"
                            "Follow the steps as mentioned below to provide Location Permission:\n"
                            "- Open Settings App\n"
                            "- Go to 'Apps' section\n"
                            "- List of apps will be shown. Find this application.\n"
                            "- Go to the 'Permissions' section & Provide Location Permission as mentioned\n"
                            "Note: Above mentioned steps can vary as per the device manufacturer.",
                        style: TextStyle(fontSize: 15, color: Colors.black87, height: 1.5),
                      ),
                    ],
                  ),
                ),
              ),

              // Bottom-aligned button
              Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  color: Colors.white,
                  child: SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      onPressed: onContinue,
                      child: const Text(
                        "Continue",
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}