import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:travel_app/pages/home/confirmation_page.dart';
import 'package:travel_app/pages/home/flight_page.dart';
import 'package:travel_app/pages/home/flight_trip.dart';
import 'package:travel_app/pages/home/my_trip_page.dart';
import 'package:travel_app/pages/home/page_page_page.dart';
import 'package:travel_app/pages/home/payment_method_page.dart';
import 'package:travel_app/pages/home/payment_page.dart';
import 'package:travel_app/pages/home/places_details_page.dart';
import 'package:travel_app/pages/home/popular_package_details_page.dart';
import 'package:travel_app/pages/home/popular_page.dart';
import 'package:travel_app/pages/home/saved_page.dart';
import 'package:travel_app/pages/home/scan_card.dart';
import 'package:travel_app/pages/home/search_flight_page.dart';
import 'package:travel_app/pages/home/select_confirmation_page.dart';
import 'package:travel_app/pages/home/select_flight_page.dart';
import 'package:travel_app/pages/home/settings_page.dart';
import 'package:travel_app/pages/home/travel_details_page.dart';
import 'package:travel_app/pages/register/onboarding_page.dart';
import 'package:travel_app/pages/register/reset_password-page.dart';
import 'package:travel_app/pages/register/set_new_password_page.dart';
import 'package:travel_app/pages/register/sign_in_page.dart';
import 'package:travel_app/pages/register/sign_up_page.dart';
import 'package:travel_app/pages/splash/main_page.dart';
import 'package:travel_app/providers/theme_provider.dart';
import 'package:travel_app/supabase/supabase_config.dart';
// ... qolgan importlaringiz o'zgarishsiz qoladi

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await SupabaseConfig.init();

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('ru'), Locale('uz')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      child: ChangeNotifierProvider(
        create: (_) => ThemeProvider(),
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();

    return MaterialApp(
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: themeProvider.themeMode,
      debugShowCheckedModeBanner: false,
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      home: MainPage(),
    );
  }
}