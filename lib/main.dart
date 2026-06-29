import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:travel_app/components/calendar_widget.dart';
import 'package:travel_app/models/app_theme.dart';
import 'package:travel_app/pages/home/confirmation_page.dart';
import 'package:travel_app/pages/home/flight_page.dart';
import 'package:travel_app/pages/home/flight_trip.dart' show FlightTrip;
import 'package:travel_app/pages/home/home_page.dart';
import 'package:travel_app/pages/home/payment_method_page.dart';
import 'package:travel_app/pages/home/payment_page.dart';
import 'package:travel_app/pages/home/places_details_page.dart';
import 'package:travel_app/pages/home/popular_page.dart';
import 'package:travel_app/pages/home/search_flight_page.dart';
import 'package:travel_app/pages/home/select_confirmation_page.dart';
import 'package:travel_app/pages/home/select_flight_page.dart';
import 'package:travel_app/pages/home/travel_details_page.dart';
import 'package:travel_app/pages/home/popular_package_details_page.dart';
import 'package:travel_app/pages/register/onboarding_page.dart';
import 'package:travel_app/pages/register/reset_password-page.dart';
import 'package:travel_app/pages/register/set_new_password_page.dart';
import 'package:travel_app/pages/register/sign_in_page.dart';
import 'package:travel_app/pages/register/sign_up_page.dart';
import 'package:travel_app/pages/register/vertification_page.dart';
import 'package:travel_app/pages/splash/main_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: .light(),
      darkTheme: .dark(),
      themeMode: .system,
      debugShowCheckedModeBanner: false,
      home: FlightTrip(),
    );
  }
}
