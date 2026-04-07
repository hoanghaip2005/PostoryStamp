import 'package:flutter/material.dart';

import '../models/postory_models.dart';
import '../theme/postory_theme.dart';
import 'common_widgets.dart';

class MomentCardFrame extends StatelessWidget {
  const MomentCardFrame({
    super.key,
    required this.cardType,
    required this.child,
    this.mini = false,
  });

  final CardType cardType;
  final Widget child;
  final bool mini;

  @override
  Widget build(BuildContext context) {
    return switch (cardType) {
      CardType.stamp => _StampFrame(child: child, mini: mini),
      CardType.ticket => _TicketFrame(child: child, mini: mini),
      CardType.postcard => _PostcardFrame(child: child, mini: mini),
      CardType.passport => _PassportFrame(child: child, mini: mini),
      CardType.film => _FilmFrame(child: child, mini: mini),
    };
  }
}

class MomentCardWidget extends StatelessWidget {
  const MomentCardWidget({
    super.key,
    required this.card,
    this.mini = false,
    this.showMeta = true,
    this.onTap,
  });

  final MomentCard card;
  final bool mini;
  final bool showMeta;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final imageHeight = mini ? 126.0 : 210.0;
    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PostoryImage(
          imageRef: card.imageUrl,
          height: imageHeight,
          width: double.infinity,
          borderRadius: BorderRadius.circular(
            card.cardType == CardType.postcard ? 6 : 4,
          ),
        ),
        if (!mini)
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 10, 8, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  card.caption,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: PostoryColors.ink,
                    fontWeight: FontWeight.w600,
                    height: 1.35,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Icon(
                      Icons.place_outlined,
                      size: 12,
                      color: card.cardType == CardType.film
                          ? const Color(0xFF999999)
                          : PostoryColors.teal,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        card.location,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 11,
                          color: card.cardType == CardType.film
                              ? const Color(0xFF999999)
                              : PostoryColors.muted,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
      ],
    );

    final cardBody = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MomentCardFrame(cardType: card.cardType, mini: mini, child: content),
        if (showMeta && !mini) ...[
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              children: [
                PostoryImage(
                  imageRef: card.user.avatarUrl,
                  width: 22,
                  height: 22,
                  borderRadius: BorderRadius.circular(999),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '${card.user.name} · ${card.mood}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      color: PostoryColors.muted,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Flexible(
                  child: Wrap(
                    spacing: 8,
                    children: card.reactions
                        .map(
                          (reaction) => Text(
                            '${reaction.emoji} ${reaction.count}',
                            style: const TextStyle(fontSize: 11),
                          ),
                        )
                        .toList(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );

    if (onTap == null) {
      return cardBody;
    }

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: cardBody,
    );
  }
}

class _StampFrame extends StatelessWidget {
  const _StampFrame({required this.child, required this.mini});

  final Widget child;
  final bool mini;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(mini ? 8 : 14),
      decoration: BoxDecoration(
        color: PostoryColors.paper,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: PostoryColors.teal.withOpacity(0.12),
            blurRadius: 16,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: PostoryColors.teal.withOpacity(0.25),
                width: 1.5,
              ),
            ),
            child: child,
          ),
          Positioned(
            right: 8,
            top: 8,
            child: Container(
              width: mini ? 24 : 34,
              height: mini ? 24 : 34,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: PostoryColors.coral.withOpacity(0.6),
                  width: 2,
                ),
              ),
              child: Center(
                child: Container(
                  width: mini ? 12 : 18,
                  height: mini ? 12 : 18,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: PostoryColors.coral.withOpacity(0.35),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TicketFrame extends StatelessWidget {
  const _TicketFrame({required this.child, required this.mini});

  final Widget child;
  final bool mini;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          decoration: BoxDecoration(
            color: PostoryColors.paper,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: PostoryColors.teal.withOpacity(0.14),
                blurRadius: 18,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: Column(
              children: [
                Container(height: 8, color: PostoryColors.teal),
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    mini ? 8 : 14,
                    mini ? 8 : 14,
                    mini ? 8 : 14,
                    mini ? 8 : 12,
                  ),
                  child: child,
                ),
                if (!mini)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                    child: Row(
                      children: [
                        Text(
                          'MOMENT CARD',
                          style: TextStyle(
                            fontSize: 10,
                            letterSpacing: 1.4,
                            color: PostoryColors.teal.withOpacity(0.8),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const Spacer(),
                        const Text(
                          'ADMIT ONE',
                          style: TextStyle(
                            fontSize: 10,
                            color: PostoryColors.muted,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
        if (!mini) ...[
          const Positioned(
            left: -1,
            top: 148,
            child: _TicketNotch(alignment: Alignment.centerLeft),
          ),
          const Positioned(
            right: -1,
            top: 148,
            child: _TicketNotch(alignment: Alignment.centerRight),
          ),
        ],
      ],
    );
  }
}

class _TicketNotch extends StatelessWidget {
  const _TicketNotch({required this.alignment});

  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 18,
      height: 38,
      decoration: BoxDecoration(
        color: PostoryColors.background,
        borderRadius: BorderRadius.horizontal(
          left: alignment == Alignment.centerRight
              ? const Radius.circular(20)
              : Radius.zero,
          right: alignment == Alignment.centerLeft
              ? const Radius.circular(20)
              : Radius.zero,
        ),
      ),
    );
  }
}

class _PostcardFrame extends StatelessWidget {
  const _PostcardFrame({required this.child, required this.mini});

  final Widget child;
  final bool mini;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(mini ? 8 : 12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFEF7),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: PostoryColors.mutedLight),
        boxShadow: const [
          BoxShadow(
            color: Color(0x18000000),
            blurRadius: 16,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        children: [
          Column(
            children: [
              child,
              if (!mini) ...[
                const SizedBox(height: 8),
                ...List.generate(
                  3,
                  (index) => Container(
                    margin: const EdgeInsets.only(bottom: 4),
                    height: 1,
                    color: PostoryColors.mutedLight,
                  ),
                ),
              ],
            ],
          ),
          Positioned(
            top: 0,
            right: 0,
            child: Container(
              width: 24,
              height: 30,
              decoration: BoxDecoration(
                color: PostoryColors.paper.withOpacity(0.7),
                borderRadius: BorderRadius.circular(4),
                border: Border.all(
                  color: PostoryColors.coral.withOpacity(0.45),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PassportFrame extends StatelessWidget {
  const _PassportFrame({required this.child, required this.mini});

  final Widget child;
  final bool mini;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(mini ? 8 : 14),
      decoration: BoxDecoration(
        color: PostoryColors.teal,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: PostoryColors.teal.withOpacity(0.28),
            blurRadius: 20,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Stack(
        children: [
          Column(
            children: [
              Container(
                padding: EdgeInsets.all(mini ? 5 : 8),
                decoration: BoxDecoration(
                  color: PostoryColors.paper,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: child,
              ),
              if (!mini) ...[
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 1,
                        color: PostoryColors.paper.withOpacity(0.35),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        'POSTORY',
                        style: TextStyle(
                          color: PostoryColors.paper.withOpacity(0.65),
                          fontSize: 9,
                          letterSpacing: 2.4,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        height: 1,
                        color: PostoryColors.paper.withOpacity(0.35),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
          Positioned(
            bottom: 6,
            right: 6,
            child: Container(
              width: mini ? 30 : 40,
              height: mini ? 30 : 40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: PostoryColors.coral.withOpacity(0.55),
                  width: 2,
                ),
              ),
              alignment: Alignment.center,
              child: Text(
                'VISA',
                style: TextStyle(
                  color: PostoryColors.paper.withOpacity(0.85),
                  fontSize: mini ? 7 : 8,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FilmFrame extends StatelessWidget {
  const _FilmFrame({required this.child, required this.mini});

  final Widget child;
  final bool mini;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: PostoryColors.film,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Color(0x33000000),
            blurRadius: 20,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        children: [
          _FilmPerforation(mini: mini),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: mini ? 6 : 10,
              vertical: mini ? 6 : 10,
            ),
            child: child,
          ),
          _FilmPerforation(mini: mini),
          if (!mini)
            const Padding(
              padding: EdgeInsets.fromLTRB(12, 0, 12, 10),
              child: Row(
                children: [
                  Text(
                    'POSTORY',
                    style: TextStyle(fontSize: 9, color: Color(0xFF757575)),
                  ),
                  Spacer(),
                  Text(
                    '36 EXP',
                    style: TextStyle(fontSize: 9, color: Color(0xFF757575)),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _FilmPerforation extends StatelessWidget {
  const _FilmPerforation({required this.mini});

  final bool mini;

  @override
  Widget build(BuildContext context) {
    final count = mini ? 5 : 7;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(
          count,
          (index) => Container(
            width: mini ? 10 : 12,
            height: mini ? 12 : 16,
            decoration: BoxDecoration(
              color: const Color(0xFF2C2C2C),
              borderRadius: BorderRadius.circular(2),
              border: Border.all(color: const Color(0xFF4A4A4A)),
            ),
          ),
        ),
      ),
    );
  }
}
