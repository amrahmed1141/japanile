import 'package:supabase_flutter/supabase_flutter.dart';
import '../env/supabase_config.dart';

class SupabaseClientManager {
  static SupabaseClient? _instance;

  static Future<void> init() async {
    await Supabase.initialize(
      url: SupabaseConfig.supabaseUrl,
      anonKey: SupabaseConfig.supabaseAnonKey,
    );
    _instance = Supabase.instance.client;
  }

  static SupabaseClient get client {
    if (_instance == null) {
      throw Exception(
          'SupabaseClient not initialized. Call SupabaseClientManager.init() first.');
    }
    return _instance!;
  }
}
