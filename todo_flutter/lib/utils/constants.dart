import 'package:flutter/material.dart';

class Constants {
  static const String apiBaseUrl = 'http://localhost:3000/api';
  
  static const Map<String, Color> priorityColors = {
    'low': Colors.green,
    'medium': Colors.orange,
    'high': Colors.red,
  };

  static const Map<String, String> priorityLabels = {
    'low': 'Basse',
    'medium': 'Moyenne',
    'high': 'Haute',
  };
}