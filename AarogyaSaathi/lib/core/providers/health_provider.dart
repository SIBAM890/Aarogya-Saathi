import 'package:flutter/material.dart';
import '../../data/models/health_card.dart';
import '../services/ai_service.dart';
import '../db/app_database.dart';

class HealthProvider with ChangeNotifier {
  HealthCard? _userCard;
  final AIService _aiService = AIService();
  final AppDatabase _db = AppDatabase.instance;

  HealthCard? get userCard => _userCard;
  String get deviceId => "SAATHI_USER_001"; // Placeholder for MVP

  Future<void> loadUserCard() async {
    final data = await _db.getHealthCard(deviceId);
    if (data != null) {
      _userCard = HealthCard.fromMap(data);
      notifyListeners();
    }
  }

  Future<void> saveUserCard(HealthCard card) async {
    await _db.saveHealthCard(card.toMap());
    _userCard = card;
    notifyListeners();
  }

  Future<Map<String, dynamic>> getAIAnalysis(String symptoms) async {
    return await _aiService.checkSymptoms(symptoms, deviceId);
  }
}
