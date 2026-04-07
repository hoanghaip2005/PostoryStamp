import 'package:flutter/material.dart';

import '../models/postory_models.dart';
import '../screens/capture_screens.dart';
import '../screens/home_screens.dart';
import '../screens/onboarding_screens.dart';
import '../screens/social_screens.dart';

class PostoryRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    final uri = Uri.parse(settings.name ?? '/');

    switch (uri.path) {
      case '/':
        return _page(settings, const SplashScreen());
      case '/auth':
        return _page(
          settings,
          AuthScreen(initialLogin: uri.queryParameters['mode'] == 'login'),
        );
      case '/home':
        return _page(settings, const HomeScreen());
      case '/camera':
        return _page(
          settings,
          CameraScreen(startOnGallery: uri.queryParameters['tab'] == 'gallery'),
        );
      case '/preview':
        return _page(
          settings,
          PreviewScreen(
            imageRef: Uri.decodeComponent(uri.queryParameters['img'] ?? ''),
            initialType: cardTypeFromSlug(uri.queryParameters['type']),
          ),
        );
      case '/create':
        return _page(
          settings,
          CreateCardScreen(
            imageRef: Uri.decodeComponent(uri.queryParameters['img'] ?? ''),
            cardType: cardTypeFromSlug(uri.queryParameters['type']),
          ),
        );
      case '/share':
        return _page(settings, const ShareScreen());
      case '/timeline':
        return _page(settings, const TimelineScreen());
      case '/collection':
        return _page(settings, const CollectionScreen());
      case '/inbox':
        return _page(settings, const InboxScreen());
      case '/notifications':
        return _page(settings, const NotificationsScreen());
      case '/find-friends':
        return _page(settings, const FindFriendsScreen());
      case '/profile':
        return _page(settings, const ProfileScreen());
      default:
        break;
    }

    if (uri.pathSegments.length == 2 && uri.pathSegments.first == 'card') {
      return _page(settings, CardDetailScreen(cardId: uri.pathSegments[1]));
    }

    if (uri.pathSegments.length == 2 && uri.pathSegments.first == 'chat') {
      return _page(settings, ChatScreen(conversationId: uri.pathSegments[1]));
    }

    return _page(settings, const _UnknownScreen());
  }

  static MaterialPageRoute<void> _page(RouteSettings settings, Widget child) {
    return MaterialPageRoute<void>(settings: settings, builder: (_) => child);
  }
}

class _UnknownScreen extends StatelessWidget {
  const _UnknownScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: TextButton(
          onPressed: () => Navigator.of(
            context,
          ).pushNamedAndRemoveUntil('/', (route) => false),
          child: const Text('Màn hình không tồn tại. Quay về trang đầu'),
        ),
      ),
    );
  }
}
