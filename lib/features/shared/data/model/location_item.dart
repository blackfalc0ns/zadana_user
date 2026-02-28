import 'package:flutter/material.dart';

enum LocationStatus {
  available,
  selected,
  unavailable,
}

class LocationItem {
  final String id;
  final String title;
  final String subtitle;
  final LocationStatus status;
  final VoidCallback? onTap;

  LocationItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.status,
    this.onTap,
  });
}
