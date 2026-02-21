import 'package:flutter/material.dart';
import '../ui/screens/home/home_screen.dart';
import '../ui/screens/symptom_checker/voice_input_screen.dart';
import '../ui/screens/health_card/health_card_screen.dart';
import '../ui/screens/medicine_scanner/scanner_screen.dart';
import '../ui/screens/emergency/emergency_screen.dart';
import '../ui/screens/home/doctor_profile_screen.dart';

class AppRoutes {
  static Map<String, WidgetBuilder> get routes => {
    '/': (context) => HomeScreen(),
    '/symptom_checker': (context) => VoiceInputScreen(),
    '/health_card': (context) => HealthCardScreen(),
    '/medicine_scanner': (context) => ScannerScreen(),
    '/emergency': (context) => EmergencyScreen(),
    '/doctor_profile': (context) => DoctorProfileScreen(),
    '/symptom_result': (context) => const Center(child: Text("Symptom Results")),
  };
}
