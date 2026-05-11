import 'package:flutter/material.dart';

class FacilityFormModel {
  final String id;
  final String name;
  final String description;
  final IconData icon;
  final Color iconColor;

  FacilityFormModel({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.iconColor,
  });

  factory FacilityFormModel.fromJson(Map<String, dynamic> json) {
    return FacilityFormModel(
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
      case 'health':
        return Icons.health_and_safety;
      case 'storage':
        return Icons.storage;
      default:
        return Icons.description;
    }
  }

  // Mock data for testing
  static List<FacilityFormModel> mockList() {
    return [
      FacilityFormModel(
        id: '1',
        name: 'Equipment Health',
        description: 'Vibration and temperature monitoring',
        icon: Icons.health_and_safety,
        iconColor: const Color(0xFF42A5F5),
      ),
      FacilityFormModel(
        id: '2',
        name: 'Storage Data',
        description: 'Tank levels and capacities',
        icon: Icons.storage,
        iconColor: const Color(0xFF42A5F5),
      ),
    ];
  }
}
