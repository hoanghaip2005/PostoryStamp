import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../config/app_env.dart';

class SupabaseBootstrapResult {
  const SupabaseBootstrapResult({required this.isAuthenticated});

  final bool isAuthenticated;
}

Future<SupabaseBootstrapResult> bootstrapSupabase() async {
  await dotenv.load(fileName: '.env');

  await Supabase.initialize(
    url: AppEnv.supabaseUrl,
    anonKey: AppEnv.supabasePublishableKey,
  );

  return SupabaseBootstrapResult(
    isAuthenticated: Supabase.instance.client.auth.currentSession != null,
  );
}
