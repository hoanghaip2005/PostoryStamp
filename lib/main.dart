import 'package:flutter/widgets.dart';

import 'src/supabase/supabase_bootstrap.dart';
import 'src/postory_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final bootstrap = await bootstrapSupabase();
  runApp(PostoryApp(isAuthenticated: bootstrap.isAuthenticated));
}
