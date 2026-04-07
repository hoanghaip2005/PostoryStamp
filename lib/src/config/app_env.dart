import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppEnv {
  static String get supabaseUrl => _required('SUPABASE_URL');

  static String get supabasePublishableKey =>
      _required('SUPABASE_PUBLISHABLE_KEY');

  static String? get supabaseStoragePublicUrl =>
      _optional('SUPABASE_STORAGE_PUBLIC_URL');

  static String _required(String key) {
    final value = _optional(key);
    if (value == null) {
      throw StateError(
        'Thiếu cấu hình $key trong file .env. Hãy kiểm tra lại Supabase config.',
      );
    }
    return value;
  }

  static String? _optional(String key) {
    final value = dotenv.env[key]?.trim();
    if (value == null || value.isEmpty) {
      return null;
    }
    return value;
  }
}
