import 'package:flutter/material.dart';

enum FrameShape {
  rectangle('Rectangle'),
  round('Round'),
  aviator('Aviator'),
  catEye('Cat-Eye'),
  wayfarer('Wayfarer');

  const FrameShape(this.label);
  final String label;
}

enum SpectacleCategory {
  all('All'),
  eyeglasses('Eyeglasses'),
  sunglasses('Sunglasses'),
  blueLight('Blue Light'),
  kids('Kids');

  const SpectacleCategory(this.label);
  final String label;
}

class FrameColorOption {
  const FrameColorOption({
    required this.name,
    required this.frameColor,
    required this.lensTint,
  });

  final String name;
  final Color frameColor;
  final Color lensTint;
}

class LensPackage {
  const LensPackage({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.extraPrice,
  });

  final String id;
  final String title;
  final String subtitle;
  final int extraPrice;
}

class Spectacle {
  const Spectacle({
    required this.id,
    required this.name,
    required this.brand,
    required this.category,
    required this.frameShape,
    required this.price,
    required this.originalPrice,
    required this.rating,
    required this.reviewCount,
    required this.frameWidth,
    required this.material,
    required this.weight,
    required this.description,
    required this.features,
    required this.colorOptions,
    this.isBestseller = false,
  });

  final String id;
  final String name;
  final String brand;
  final SpectacleCategory category;
  final FrameShape frameShape;
  final int price;
  final int originalPrice;
  final double rating;
  final int reviewCount;
  final String frameWidth;
  final String material;
  final String weight;
  final String description;
  final List<String> features;
  final List<FrameColorOption> colorOptions;
  final bool isBestseller;

  int get discountPercent =>
      (((originalPrice - price) / originalPrice) * 100).round();
}

class CartItem {
  CartItem({
    required this.spectacle,
    required this.colorOption,
    required this.lensPackage,
    this.quantity = 1,
  });

  final Spectacle spectacle;
  final FrameColorOption colorOption;
  final LensPackage lensPackage;
  int quantity;

  int get unitPrice => spectacle.price + lensPackage.extraPrice;
  int get totalPrice => unitPrice * quantity;
}
