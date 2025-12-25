
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';

final logger = Logger();

final fireStore = FirebaseFirestore.instance;
final mAuth = FirebaseAuth.instance;


    IconData getVehicleIcon(String? vehicleType) {
  switch (vehicleType?.toLowerCase()) {
    case 'bike':
      return Icons.pedal_bike_rounded;
    case 'keke':
      return Icons.electric_rickshaw_rounded;
    case 'van':
      return Icons.airport_shuttle_rounded;
    case 'taxi':
    case 'car':
      return Icons.local_taxi_rounded;
    default:
      return Icons.directions_car_rounded;
  }
}

Color getVehicleColor(String? vehicleColor) {
  switch (vehicleColor?.toLowerCase()) {
    case 'red':
      return Colors.red;
    case 'black':
      return Colors.black;
    case 'white':
      return Colors.grey.shade400;
    case 'yellow':
      return const Color.fromARGB(255, 225, 184, 48);
    default:
      return Colors.grey;
  }
}