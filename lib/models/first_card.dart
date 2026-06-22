
import 'package:flutter/cupertino.dart';
import 'package:travel_app/models/app_theme.dart';


class FirstCard {
  String name;
  String location;
  double rating;
  String price;
  String image;
  IconData icon;

  FirstCard({
    required this.name,
    required this.location,
    required this.rating,
    required this.price,
    required this.image,
    required this.icon,
  });
}