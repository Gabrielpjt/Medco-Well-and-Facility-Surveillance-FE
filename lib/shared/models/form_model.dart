import 'package:flutter/material.dart';

class FormModel {
  final String id;
  final String name;
  final String description;
  final IconData icon;
  final Color iconColor;

  FormModel({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.iconColor,
  });

  factory FormModel.fromJson(Map<String, dynamic> json) {
    return FormModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      icon: _getIconFromString(json['icon'] ?? 'description'),
      iconColor: Color(json['icon_color'] ?? 0xFF42A5F5),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'icon': icon.codePoint.toString(),
      'icon_color': iconColor.value,
    };
  }

  static IconData _getIconFromString(String iconName) {
    switch (iconName) {
      case 'pressure':
        return Icons.compress;
      case 'test':
        return Icons.science;
      case 'equipment':
        return Icons.settings_input_component;
      case 'chemical':
        return Icons.science_outlined;
      case 'integrity':
        return Icons.shield;
      default:
        return Icons.description;
    }
  }

  // Mock data for testing
  static List<FormModel> mockList() {
    return [
      FormModel(
        id: '1',
        name: 'Well Head Pressure (WHP)',
        description: 'Pressure and choke monitoring',
        icon: Icons.compress,
        iconColor: const Color(0xFF42A5F5),
      ),
      FormModel(
        id: '2',
        name: 'Well Test Data',
        description: 'Recording oil, gas, and water rates',
        icon: Icons.science,
        iconColor: const Color(0xFF42A5F5),
      ),
      FormModel(
        id: '3',
        name: 'Downhole Equipment',
        description: 'ESP and pump monitoring',
        icon: Icons.settings_input_component,
        iconColor: const Color(0xFF26C6DA),
      ),
      FormModel(
        id: '4',
        name: 'Chemical Injection',
        description: 'Dosing and tank level monitoring',
        icon: Icons.science_outlined,
        iconColor: const Color(0xFF26A69A),
      ),
      FormModel(
        id: '5',
        name: 'Well Integrity',
        description: 'Valve and corrosion checks',
        icon: Icons.shield,
        iconColor: const Color(0xFFFF9800),
      ),
    ];
  }
}
