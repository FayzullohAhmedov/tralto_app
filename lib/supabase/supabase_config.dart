import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseConfig {
  // Ikkala ilovada ham AYNAN shu qiymatlar bo'lishi kerak
  static const String url = 'https://qrgiugrwipuhluucbjfa.supabase.co';
  // "Ключ для публикации" (sb_publishable_...) — Settings > API Keys dan TO'LIQ nusxalab oling
  static const String anonKey = 'sb_publishable_BejKHMvOe-NWxKqx3B6XtQ_viNjijZ9'; // to'liq qiymatni qo'ying

  static Future<void> init() async {
    await Supabase.initialize(
      url: url,
      anonKey: anonKey,
    );
  }
}

// Global client — bu orqali istalgan joyda so'rov yuborasiz
final supabase = Supabase.instance.client;