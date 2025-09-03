import 'package:flutter/material.dart';

enum ItemCategory {
  food,
  electronics,
  toys,
  misc,
}

class GameItem {
  final String id;
  final String name;
  final String assetPath;
  final ItemCategory category;
  final int points;
  double x;
  double y;
  bool isVisible;
  bool isSnatched;
  String? snatchedBy;
  DateTime? snatchTime;
  double scale;
  double rotation;
  
  GameItem({
    required this.id,
    required this.name,
    required this.assetPath,
    required this.category,
    this.points = 1,
    this.x = 0,
    this.y = 0,
    this.isVisible = true,
    this.isSnatched = false,
    this.snatchedBy,
    this.snatchTime,
    this.scale = 1.0,
    this.rotation = 0.0,
  });
  
  GameItem copyWith({
    String? id,
    String? name,
    String? assetPath,
    ItemCategory? category,
    int? points,
    double? x,
    double? y,
    bool? isVisible,
    bool? isSnatched,
    String? snatchedBy,
    DateTime? snatchTime,
    double? scale,
    double? rotation,
  }) {
    return GameItem(
      id: id ?? this.id,
      name: name ?? this.name,
      assetPath: assetPath ?? this.assetPath,
      category: category ?? this.category,
      points: points ?? this.points,
      x: x ?? this.x,
      y: y ?? this.y,
      isVisible: isVisible ?? this.isVisible,
      isSnatched: isSnatched ?? this.isSnatched,
      snatchedBy: snatchedBy ?? this.snatchedBy,
      snatchTime: snatchTime ?? this.snatchTime,
      scale: scale ?? this.scale,
      rotation: rotation ?? this.rotation,
    );
  }
  
  bool contains(Offset point) {
    const double itemSize = 50.0;
    return point.dx >= x - 25 && 
           point.dx <= x + 25 &&
           point.dy >= y - 25 && 
           point.dy <= y + 25;
  }
}
