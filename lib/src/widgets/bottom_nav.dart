import 'package:flutter/material.dart';

import '../theme/postory_theme.dart';

class PostoryBottomNav extends StatelessWidget {
  const PostoryBottomNav({super.key, required this.currentRoute});

  final String currentRoute;

  bool _isActive(String path) {
    if (path == '/timeline' && currentRoute == '/collection') {
      return true;
    }
    return currentRoute == path;
  }

  void _openRoot(BuildContext context, String path) {
    if (_isActive(path)) {
      return;
    }
    Navigator.of(context).pushNamedAndRemoveUntil(path, (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    Widget buildItem({
      required IconData icon,
      required String label,
      required String path,
      bool badge = false,
    }) {
      final active = _isActive(path);
      return Expanded(
        child: InkWell(
          onTap: () => _openRoot(context, path),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Icon(
                      icon,
                      size: 22,
                      color: active
                          ? PostoryColors.teal
                          : const Color(0xFF9BA3AF),
                    ),
                    if (badge)
                      Positioned(
                        right: -6,
                        top: -5,
                        child: Container(
                          width: 14,
                          height: 14,
                          decoration: const BoxDecoration(
                            color: PostoryColors.coral,
                            shape: BoxShape.circle,
                          ),
                          alignment: Alignment.center,
                          child: const Text(
                            '2',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 8,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 10,
                    color: active
                        ? PostoryColors.teal
                        : const Color(0xFF9BA3AF),
                    fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  width: 4,
                  height: 4,
                  decoration: BoxDecoration(
                    color: active ? PostoryColors.coral : Colors.transparent,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return SafeArea(
      top: false,
      child: SizedBox(
        height: 92,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(
              top: 24,
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  border: Border(top: BorderSide(color: Color(0xFFE5E9EF))),
                ),
                child: Row(
                  children: [
                    buildItem(
                      icon: Icons.home_rounded,
                      label: 'Trang chủ',
                      path: '/home',
                    ),
                    buildItem(
                      icon: Icons.history_rounded,
                      label: 'Timeline',
                      path: '/timeline',
                    ),
                    const SizedBox(width: 68),
                    buildItem(
                      icon: Icons.chat_bubble_outline_rounded,
                      label: 'Thư',
                      path: '/inbox',
                      badge: true,
                    ),
                    buildItem(
                      icon: Icons.person_outline_rounded,
                      label: 'Cá nhân',
                      path: '/profile',
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Center(
                child: GestureDetector(
                  onTap: () => Navigator.of(context).pushNamed('/camera'),
                  child: Container(
                    width: 58,
                    height: 58,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(
                        colors: [Color(0xFFE07C54), PostoryColors.coral],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: PostoryColors.coral.withOpacity(0.45),
                          blurRadius: 18,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.photo_camera_rounded,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
