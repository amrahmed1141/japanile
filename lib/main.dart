import 'package:flutter/material.dart';
import 'core/supabase/supabase_client.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SupabaseClientManager.init();

  runApp(const JapanileApp());
}
