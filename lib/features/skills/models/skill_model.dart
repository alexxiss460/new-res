import 'package:flutter/material.dart';

class SkillModel {
  final String name;
  final IconData icon;
  final double proficiency;
  final Color color;

  const SkillModel({
    required this.name,
    required this.icon,
    required this.proficiency,
    required this.color,
  });
}
