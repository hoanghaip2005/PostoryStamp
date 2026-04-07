import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'navigation/postory_router.dart';
import 'theme/postory_theme.dart';

class PostoryApp extends StatefulWidget {
  const PostoryApp({super.key, this.isAuthenticated = false});

  final bool isAuthenticated;

  @override
  State<PostoryApp> createState() => _PostoryAppState();
}

class _PostoryAppState extends State<PostoryApp> {
  late final Future<void> _localeSetup = initializeDateFormatting('vi');

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
      future: _localeSetup,
      builder: (context, snapshot) {
        return MaterialApp(
          title: 'Postory',
          debugShowCheckedModeBanner: false,
          theme: buildPostoryTheme(),
          locale: const Locale('vi'),
          supportedLocales: const [Locale('vi'), Locale('en')],
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          initialRoute: widget.isAuthenticated ? '/home' : '/',
          onGenerateRoute: PostoryRouter.generateRoute,
        );
      },
    );
  }
}
