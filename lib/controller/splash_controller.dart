import 'dart:async';

import 'package:customer/ui/auth_screen/login_screen.dart';
import 'package:customer/ui/dashboard_screen.dart';
import 'package:customer/ui/on_boarding_screen.dart';
import 'package:customer/utils/Preferences.dart';
import 'package:customer/utils/fire_store_utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';

import '../ui/permission_explanation.dart';

class SplashController extends GetxController with WidgetsBindingObserver {
  int denialCount = 0;

  @override
  void onInit() {
    super.onInit();
    denialCount = 0;
    WidgetsBinding.instance.addObserver(this);
    checkLocationPermission();
  }

  @override
  void onClose() {
    WidgetsBinding.instance.removeObserver(this);
    super.onClose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _checkPermissionOnReturnFromSettings();
    }
  }

  Future<void> _checkPermissionOnReturnFromSettings() async {
    final status = await Permission.location.status;

    if (status.isGranted) {
      if (Get.currentRoute == '/PermissionExplanationScreen') {
        Get.back();
      }
      proceedAfterDelay();
    }
  }

  Future<void> checkLocationPermission() async {
    final status = await Permission.location.status;

    if (status.isGranted) {
      proceedAfterDelay();
    } else {
      showReason();
    }
  }

  void showReason() {
    Get.to(() => PermissionExplanationScreen(
      onContinue: () {
        requestLocationPermission();
      },
    ),
        routeName: '/PermissionExplanationScreen');
  }

  Future<void> requestLocationPermission() async {
    final result = await Permission.location.request();

    if (result.isGranted) {
      if (Get.currentRoute == '/PermissionExplanationScreen') {
        Get.back();
      }
      proceedAfterDelay();
    } else {
      denialCount++;
      if (result.isPermanentlyDenied || denialCount >= 3) {
        openAppSettings();
      }
    }
  }

  void proceedAfterDelay() {
    Timer(const Duration(seconds: 3), () => redirectScreen());
  }

  redirectScreen() async {
    if (Preferences.getBoolean(Preferences.isFinishOnBoardingKey) == false) {
      Get.offAll(const OnBoardingScreen());
    } else {
      bool isLogin = await FireStoreUtils.isLogin();
      if (isLogin == true) {
        Get.offAll(const DashBoardScreen());
      } else {
        Get.offAll(const LoginScreen());
      }
    }
  }
}