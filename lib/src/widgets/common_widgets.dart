import 'dart:io';

import 'package:flutter/material.dart';

import '../theme/postory_theme.dart';

class PostoryImage extends StatelessWidget {
  const PostoryImage({
    super.key,
    required this.imageRef,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
  });

  final String imageRef;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    Widget child;

    if (imageRef.isEmpty) {
      child = _FallbackImage(width: width, height: height);
    } else if (imageRef.startsWith('http')) {
      child = Image.network(
        imageRef,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (_, __, ___) =>
            _FallbackImage(width: width, height: height),
        loadingBuilder: (context, widget, progress) {
          if (progress == null) {
            return widget;
          }
          return _FallbackImage(width: width, height: height, loading: true);
        },
      );
    } else {
      child = Image.file(
        File(imageRef),
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (_, __, ___) =>
            _FallbackImage(width: width, height: height),
      );
    }

    if (borderRadius == null) {
      return child;
    }

    return ClipRRect(borderRadius: borderRadius!, child: child);
  }
}

class _FallbackImage extends StatelessWidget {
  const _FallbackImage({this.width, this.height, this.loading = false});

  final double? width;
  final double? height;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      color: const Color(0xFFF2F4F7),
      alignment: Alignment.center,
      child: loading
          ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : const Icon(Icons.photo_outlined, color: PostoryColors.muted),
    );
  }
}

class PostoryEmptyState extends StatelessWidget {
  const PostoryEmptyState({
    super.key,
    required this.emoji,
    required this.title,
    required this.subtitle,
  });

  final String emoji;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(emoji, style: const TextStyle(fontSize: 42)),
        const SizedBox(height: 12),
        Text(
          title,
          style: textTheme.titleLarge?.copyWith(color: PostoryColors.muted),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 6),
        Text(subtitle, style: textTheme.bodySmall, textAlign: TextAlign.center),
      ],
    );
  }
}

class PostoryPrimaryButton extends StatelessWidget {
  const PostoryPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: PostoryColors.coral,
        foregroundColor: Colors.white,
        minimumSize: const Size.fromHeight(56),
        shadowColor: PostoryColors.coral.withOpacity(0.35),
        elevation: 6,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(label),
          if (icon != null) ...[const SizedBox(width: 8), Icon(icon, size: 18)],
        ],
      ),
    );
  }
}
