import 'package:flutter/material.dart';

enum RestaurantType {
  streetfood(color: Color.fromARGB(255, 243, 212, 33), star: 0),
  french(color: Colors.blue, star: 0),
  italian(color: Color.fromARGB(255, 50, 190, 22), star: 0),
  mexican(color: Color.fromARGB(171, 187, 59, 27), star: 0),
  khmer(color: Color.fromARGB(255, 58, 206, 193), star: 0);

  final Color color;
  final double star;

  const RestaurantType({required this.color, required this.star});
}
