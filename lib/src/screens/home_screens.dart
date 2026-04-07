import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../data/mock_data.dart';
import '../models/postory_models.dart';
import '../supabase/auth_service.dart';
import '../theme/postory_theme.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/common_widgets.dart';
import '../widgets/moment_card.dart';

Future<void> _handleSignOut(BuildContext context) async {
  try {
    await appAuthService.signOut();

    if (!context.mounted) {
      return;
    }

    Navigator.of(
      context,
    ).pushNamedAndRemoveUntil('/auth?mode=login', (route) => false);
  } catch (_) {
    if (!context.mounted) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Không thể đăng xuất lúc này. Hãy thử lại.'),
        backgroundColor: PostoryColors.coral,
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final recentCards = mockCards
        .where((card) => card.user.id == currentUser.id)
        .take(3)
        .toList();
    final friendCards = mockCards
        .where((card) => card.user.id != currentUser.id)
        .take(4)
        .toList();
    final formattedDate = DateFormat(
      'EEEE, d MMMM',
      'vi',
    ).format(DateTime.now());

    return Scaffold(
      backgroundColor: PostoryColors.background,
      bottomNavigationBar: const PostoryBottomNav(currentRoute: '/home'),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Container(
              width: double.infinity,
              color: PostoryColors.paper,
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(
                        '📮 Postory',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: PostoryColors.teal,
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        onPressed: () =>
                            Navigator.of(context).pushNamed('/notifications'),
                        icon: const Icon(
                          Icons.notifications_none_rounded,
                          color: PostoryColors.teal,
                        ),
                      ),
                      GestureDetector(
                        onTap: () =>
                            Navigator.of(context).pushNamed('/profile'),
                        child: PostoryImage(
                          imageRef: currentUser.avatarUrl,
                          width: 34,
                          height: 34,
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      formattedDate,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Hôm nay bạn có kỷ niệm gì không? ☀️',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
                children: [
                  Container(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [PostoryColors.teal, PostoryColors.tealDark],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(26),
                    ),
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(26),
                              gradient: RadialGradient(
                                colors: [
                                  PostoryColors.paper.withOpacity(0.14),
                                  Colors.transparent,
                                ],
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            children: [
                              Container(
                                width: 70,
                                height: 70,
                                decoration: BoxDecoration(
                                  color: PostoryColors.paper.withOpacity(0.15),
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: PostoryColors.paper.withOpacity(
                                      0.32,
                                    ),
                                    width: 2,
                                  ),
                                ),
                                alignment: Alignment.center,
                                child: const Text(
                                  '📷',
                                  style: TextStyle(fontSize: 32),
                                ),
                              ),
                              const SizedBox(height: 14),
                              Text(
                                'Tạo Moment Card hôm nay',
                                textAlign: TextAlign.center,
                                style: Theme.of(context).textTheme.titleLarge
                                    ?.copyWith(color: PostoryColors.paper),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'Mỗi ngày là một trang mới trong nhật ký của bạn',
                                textAlign: TextAlign.center,
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(
                                      color: PostoryColors.paper.withOpacity(
                                        0.72,
                                      ),
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () =>
                              Navigator.of(context).pushNamed('/camera'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: PostoryColors.coral,
                            foregroundColor: Colors.white,
                          ),
                          icon: const Icon(Icons.photo_camera_outlined),
                          label: const Text('Chụp ảnh'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => Navigator.of(
                            context,
                          ).pushNamed('/camera?tab=gallery'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: PostoryColors.teal,
                            side: const BorderSide(
                              color: PostoryColors.mutedLight,
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                          icon: const Icon(Icons.image_outlined),
                          label: const Text('Chọn ảnh'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF8F0),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: PostoryColors.paper),
                    ),
                    child: Row(
                      children: [
                        const Text('🕰️', style: TextStyle(fontSize: 22)),
                        const SizedBox(width: 10),
                        const Expanded(
                          child: Text(
                            'Nhắc nhở kỷ niệm: 1 năm trước bạn đang ở Đà Lạt',
                            style: TextStyle(
                              fontSize: 12,
                              color: PostoryColors.ink,
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: () =>
                              Navigator.of(context).pushNamed('/timeline'),
                          icon: const Icon(
                            Icons.chevron_right_rounded,
                            color: PostoryColors.golden,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),
                  _SectionHeader(
                    title: 'Kỷ niệm của bạn',
                    actionLabel: 'Xem tất cả',
                    onPressed: () =>
                        Navigator.of(context).pushNamed('/timeline'),
                  ),
                  const SizedBox(height: 12),
                  ...recentCards.map(
                    (card) => Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: MomentCardWidget(
                        card: card,
                        onTap: () =>
                            Navigator.of(context).pushNamed('/card/${card.id}'),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  _SectionHeader(
                    title: 'Từ bạn bè',
                    actionLabel: 'Xem thêm',
                    onPressed: () =>
                        Navigator.of(context).pushNamed('/timeline'),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 264,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: friendCards.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 14),
                      itemBuilder: (context, index) {
                        final card = friendCards[index];
                        return SizedBox(
                          width: 184,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: MomentCardWidget(
                                  card: card,
                                  mini: true,
                                  showMeta: false,
                                  onTap: () => Navigator.of(
                                    context,
                                  ).pushNamed('/card/${card.id}'),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  PostoryImage(
                                    imageRef: card.user.avatarUrl,
                                    width: 18,
                                    height: 18,
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  const SizedBox(width: 6),
                                  Expanded(
                                    child: Text(
                                      card.user.name,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: Theme.of(
                                        context,
                                      ).textTheme.bodySmall,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TimelineScreen extends StatefulWidget {
  const TimelineScreen({super.key});

  @override
  State<TimelineScreen> createState() => _TimelineScreenState();
}

class _TimelineScreenState extends State<TimelineScreen> {
  String _section = 'timeline';
  String _who = 'me';
  String _filter = 'Tất cả';

  List<MomentCard> get _filteredCards {
    final cards = _who == 'me'
        ? mockCards.where((card) => card.user.id == currentUser.id)
        : mockCards.where((card) => card.user.id != currentUser.id);

    if (_filter == 'Tất cả') {
      return cards.toList();
    }

    return cards
        .where((card) => card.cardType.slug == _filter.toLowerCase())
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PostoryColors.background,
      bottomNavigationBar: const PostoryBottomNav(currentRoute: '/timeline'),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Container(
              width: double.infinity,
              color: PostoryColors.paper,
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _section == 'timeline' ? 'Timeline 📖' : 'Bộ sưu tập 📁',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: _SegmentButton(
                          label: '📖 Timeline',
                          selected: _section == 'timeline',
                          onTap: () => setState(() => _section = 'timeline'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _SegmentButton(
                          label: '📁 Bộ sưu tập',
                          selected: _section == 'collections',
                          onTap: () => setState(() => _section = 'collections'),
                        ),
                      ),
                    ],
                  ),
                  if (_section == 'timeline') ...[
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: _SegmentButton(
                            label: 'Của tôi',
                            selected: _who == 'me',
                            onTap: () => setState(() => _who = 'me'),
                            compact: true,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _SegmentButton(
                            label: 'Bạn bè',
                            selected: _who == 'friends',
                            onTap: () => setState(() => _who = 'friends'),
                            compact: true,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 42,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: const [
                          'Tất cả',
                          'Stamp',
                          'Ticket',
                          'Postcard',
                          'Passport',
                          'Film',
                        ].length,
                        separatorBuilder: (_, __) => const SizedBox(width: 8),
                        itemBuilder: (context, index) {
                          final label = const [
                            'Tất cả',
                            'Stamp',
                            'Ticket',
                            'Postcard',
                            'Passport',
                            'Film',
                          ][index];
                          final selected = label == _filter;
                          return ChoiceChip(
                            label: Text(label),
                            selected: selected,
                            onSelected: (_) => setState(() => _filter = label),
                          );
                        },
                      ),
                    ),
                  ],
                ],
              ),
            ),
            Expanded(
              child: _section == 'timeline'
                  ? _TimelineList(cards: _filteredCards)
                  : const CollectionBrowser(showStandaloneHeader: false),
            ),
          ],
        ),
      ),
    );
  }
}

class CollectionScreen extends StatelessWidget {
  const CollectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: PostoryColors.background,
      bottomNavigationBar: PostoryBottomNav(currentRoute: '/collection'),
      body: SafeArea(
        bottom: false,
        child: CollectionBrowser(showStandaloneHeader: true),
      ),
    );
  }
}

class CardDetailScreen extends StatefulWidget {
  const CardDetailScreen({super.key, required this.cardId});

  final String cardId;

  @override
  State<CardDetailScreen> createState() => _CardDetailScreenState();
}

class _CardDetailScreenState extends State<CardDetailScreen> {
  static const List<String> _reactionEmojis = [
    '❤️',
    '🌸',
    '☕',
    '🌅',
    '✨',
    '😍',
    '🥹',
  ];

  late MomentCard _card;
  late List<CardReaction> _reactions;
  bool _showPicker = false;
  bool _saved = false;

  @override
  void initState() {
    super.initState();
    _card = mockCards.firstWhere(
      (card) => card.id == widget.cardId,
      orElse: () => mockCards.first,
    );
    _reactions = List<CardReaction>.from(_card.reactions);
  }

  void _toggleReaction(String emoji) {
    setState(() {
      final index = _reactions.indexWhere((item) => item.emoji == emoji);
      if (index == -1) {
        _reactions = [
          ..._reactions,
          CardReaction(emoji: emoji, count: 1, reacted: true),
        ];
        _showPicker = false;
        return;
      }

      final target = _reactions[index];
      if (target.reacted) {
        final updated = target.count > 1
            ? target.copyWith(count: target.count - 1, reacted: false)
            : null;
        _reactions = [
          for (var i = 0; i < _reactions.length; i++)
            if (i != index) _reactions[i] else if (updated != null) updated,
        ];
      } else {
        _reactions[index] = target.copyWith(
          count: target.count + 1,
          reacted: true,
        );
      }
      _showPicker = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final formattedDate = DateFormat(
      'EEEE, d MMMM yyyy',
      'vi',
    ).format(_card.date);
    return Scaffold(
      backgroundColor: PostoryColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: IconButton.styleFrom(
                      backgroundColor: PostoryColors.paper,
                    ),
                    icon: const Icon(
                      Icons.arrow_back_rounded,
                      color: PostoryColors.teal,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () => setState(() => _saved = !_saved),
                    style: IconButton.styleFrom(
                      backgroundColor: PostoryColors.paper,
                    ),
                    icon: Icon(
                      _saved
                          ? Icons.bookmark_rounded
                          : Icons.bookmark_outline_rounded,
                      color: _saved ? PostoryColors.coral : PostoryColors.muted,
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    onPressed: () => Navigator.of(context).pushNamed('/share'),
                    style: IconButton.styleFrom(
                      backgroundColor: PostoryColors.paper,
                    ),
                    icon: const Icon(
                      Icons.share_outlined,
                      color: PostoryColors.muted,
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    onPressed: () {},
                    style: IconButton.styleFrom(
                      backgroundColor: PostoryColors.paper,
                    ),
                    icon: const Icon(
                      Icons.flag_outlined,
                      color: PostoryColors.muted,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
                children: [
                  Row(
                    children: [
                      PostoryImage(
                        imageRef: _card.user.avatarUrl,
                        width: 46,
                        height: 46,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _card.user.name,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          Text(
                            formattedDate,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  MomentCardWidget(card: _card, showMeta: false),
                  const SizedBox(height: 18),
                  Text(
                    _card.caption,
                    style: Theme.of(
                      context,
                    ).textTheme.titleLarge?.copyWith(height: 1.35),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _InfoChip(label: _card.mood),
                      _InfoChip(label: '📍 ${_card.location}'),
                      if (_card.collection != null)
                        _InfoChip(label: '📁 ${_card.collection}'),
                    ],
                  ),
                  if (_card.note != null) ...[
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF8F0),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: PostoryColors.paper),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            '🔒 Ghi chú riêng tư',
                            style: TextStyle(
                              color: PostoryColors.golden,
                              fontWeight: FontWeight.w700,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '"${_card.note}"',
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
                                  color: PostoryColors.muted,
                                  fontStyle: FontStyle.italic,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: 18),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      ..._reactions.map(
                        (reaction) => OutlinedButton(
                          onPressed: () => _toggleReaction(reaction.emoji),
                          style: OutlinedButton.styleFrom(
                            backgroundColor: reaction.reacted
                                ? PostoryColors.paper
                                : Colors.white,
                            side: BorderSide(
                              color: reaction.reacted
                                  ? PostoryColors.coral
                                  : PostoryColors.mutedLight,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(999),
                            ),
                          ),
                          child: Text('${reaction.emoji} ${reaction.count}'),
                        ),
                      ),
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          OutlinedButton(
                            onPressed: () =>
                                setState(() => _showPicker = !_showPicker),
                            style: OutlinedButton.styleFrom(
                              backgroundColor: Colors.white,
                              side: const BorderSide(
                                color: PostoryColors.mutedLight,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(999),
                              ),
                            ),
                            child: const Text('+ 😊'),
                          ),
                          if (_showPicker)
                            Positioned(
                              bottom: 46,
                              left: 0,
                              child: Material(
                                color: Colors.white,
                                elevation: 8,
                                borderRadius: BorderRadius.circular(16),
                                child: Padding(
                                  padding: const EdgeInsets.all(8),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: _reactionEmojis
                                        .map(
                                          (emoji) => IconButton(
                                            onPressed: () =>
                                                _toggleReaction(emoji),
                                            icon: Text(
                                              emoji,
                                              style: const TextStyle(
                                                fontSize: 22,
                                              ),
                                            ),
                                          ),
                                        )
                                        .toList(),
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () =>
                              Navigator.of(context).pushNamed('/share'),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(
                              color: PostoryColors.mutedLight,
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                          icon: const Icon(
                            Icons.share_outlined,
                            color: PostoryColors.teal,
                          ),
                          label: const Text('Chia sẻ lại'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () =>
                              Navigator.of(context).pushNamed('/inbox'),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(
                              color: PostoryColors.mutedLight,
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                          icon: const Icon(Icons.chat_bubble_outline_rounded),
                          label: const Text('Nhắn tin'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _tab = 'cards';

  @override
  Widget build(BuildContext context) {
    final myCards = mockCards
        .where((card) => card.user.id == currentUser.id)
        .toList();
    final featuredCollections = collections.take(3).toList();

    return Scaffold(
      backgroundColor: PostoryColors.background,
      bottomNavigationBar: const PostoryBottomNav(currentRoute: '/profile'),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Container(
              width: double.infinity,
              color: PostoryColors.paper,
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 18),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(
                        'Hồ sơ',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const Spacer(),
                      IconButton(
                        onPressed: () => setState(() => _tab = 'settings'),
                        icon: const Icon(
                          Icons.settings_outlined,
                          color: PostoryColors.teal,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Stack(
                        children: [
                          PostoryImage(
                            imageRef: currentUser.avatarUrl,
                            width: 84,
                            height: 84,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          Positioned(
                            right: 0,
                            bottom: 0,
                            child: Container(
                              width: 28,
                              height: 28,
                              decoration: const BoxDecoration(
                                color: PostoryColors.coral,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.photo_camera_rounded,
                                color: Colors.white,
                                size: 16,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              currentUser.name,
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              currentUser.username,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              currentUser.bio,
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      _ProfileStat(
                        label: 'Kỷ niệm',
                        value: currentUser.cardCount.toString(),
                      ),
                      _ProfileStat(
                        label: 'Người theo dõi',
                        value: currentUser.followersCount.toString(),
                      ),
                      _ProfileStat(
                        label: 'Đang theo dõi',
                        value: currentUser.followingCount.toString(),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: PostoryColors.teal,
                            foregroundColor: Colors.white,
                          ),
                          child: const Text('Chỉnh sửa hồ sơ'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      OutlinedButton(
                        onPressed: () =>
                            Navigator.of(context).pushNamed('/find-friends'),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 16,
                          ),
                          side: const BorderSide(
                            color: PostoryColors.mutedLight,
                          ),
                        ),
                        child: const Icon(
                          Icons.person_add_alt_1_rounded,
                          color: PostoryColors.teal,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: _SegmentButton(
                          label: '📷 Kỷ niệm',
                          selected: _tab == 'cards',
                          onTap: () => setState(() => _tab = 'cards'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _SegmentButton(
                          label: '⚙️ Cài đặt',
                          selected: _tab == 'settings',
                          onTap: () => setState(() => _tab = 'settings'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: _tab == 'cards'
                  ? ListView(
                      padding: const EdgeInsets.fromLTRB(20, 18, 20, 16),
                      children: [
                        const Text(
                          'Bộ sưu tập nổi bật',
                          style: TextStyle(
                            color: PostoryColors.muted,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 10),
                        SizedBox(
                          height: 120,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: featuredCollections.length,
                            separatorBuilder: (_, __) =>
                                const SizedBox(width: 12),
                            itemBuilder: (context, index) {
                              final item = featuredCollections[index];
                              return InkWell(
                                onTap: () => Navigator.of(
                                  context,
                                ).pushNamed('/collection'),
                                borderRadius: BorderRadius.circular(16),
                                child: SizedBox(
                                  width: 92,
                                  child: Column(
                                    children: [
                                      Expanded(
                                        child: PostoryImage(
                                          imageRef: item.coverUrl,
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        item.name,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(fontSize: 11),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 18),
                        const Text(
                          'Tất cả kỷ niệm',
                          style: TextStyle(
                            color: PostoryColors.muted,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 10),
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: myCards.length,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 10,
                                mainAxisSpacing: 10,
                                childAspectRatio: 1,
                              ),
                          itemBuilder: (context, index) {
                            final card = myCards[index];
                            return InkWell(
                              onTap: () => Navigator.of(
                                context,
                              ).pushNamed('/card/${card.id}'),
                              borderRadius: BorderRadius.circular(18),
                              child: Stack(
                                fit: StackFit.expand,
                                children: [
                                  PostoryImage(
                                    imageRef: card.imageUrl,
                                    borderRadius: BorderRadius.circular(18),
                                  ),
                                  Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(18),
                                      gradient: const LinearGradient(
                                        colors: [
                                          Colors.transparent,
                                          Color(0x99000000),
                                        ],
                                        begin: Alignment.topCenter,
                                        end: Alignment.bottomCenter,
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    left: 10,
                                    right: 10,
                                    bottom: 10,
                                    child: Text(
                                      card.location.isEmpty
                                          ? card.mood
                                          : card.location,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 11,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ],
                    )
                  : ListView(
                      padding: const EdgeInsets.fromLTRB(20, 18, 20, 16),
                      children: [
                        _SettingsGroup(
                          title: 'Tài khoản',
                          items: const [
                            _SettingsItem(
                              icon: Icons.verified_user_outlined,
                              label: 'Xác minh tài khoản',
                              subtitle: 'Email đã xác minh',
                            ),
                            _SettingsItem(
                              icon: Icons.lock_outline_rounded,
                              label: 'Đổi mật khẩu',
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        _SettingsGroup(
                          title: 'Quyền riêng tư',
                          items: const [
                            _SettingsItem(
                              icon: Icons.lock_outline_rounded,
                              label: 'Tài khoản riêng tư',
                              subtitle: 'Tắt',
                            ),
                            _SettingsItem(
                              icon: Icons.shield_outlined,
                              label: 'Chặn người dùng',
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        _SettingsGroup(
                          title: 'Thông báo',
                          items: const [
                            _SettingsItem(
                              icon: Icons.notifications_none_rounded,
                              label: 'Thông báo đẩy',
                              subtitle: 'Bật',
                            ),
                            _SettingsItem(
                              icon: Icons.history_toggle_off_rounded,
                              label: 'Nhắc nhở kỷ niệm',
                              subtitle: 'Hàng ngày',
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        OutlinedButton.icon(
                          onPressed: () => _handleSignOut(context),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(
                              color: PostoryColors.mutedLight,
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                          icon: const Icon(
                            Icons.logout_rounded,
                            color: PostoryColors.coral,
                          ),
                          label: const Text(
                            'Đăng xuất',
                            style: TextStyle(color: PostoryColors.coral),
                          ),
                        ),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TimelineList extends StatelessWidget {
  const _TimelineList({required this.cards});

  final List<MomentCard> cards;

  @override
  Widget build(BuildContext context) {
    if (cards.isEmpty) {
      return const Center(
        child: PostoryEmptyState(
          emoji: '📭',
          title: 'Chưa có kỷ niệm nào',
          subtitle: 'Tạo một Moment Card để bắt đầu nhật ký của bạn',
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 16),
      itemCount: cards.length,
      separatorBuilder: (_, __) => const SizedBox(height: 18),
      itemBuilder: (context, index) {
        final card = cards[index];
        final formattedDate = DateFormat(
          'dd MMMM yyyy',
          'vi',
        ).format(card.date);
        final showDivider = index == 0 || card.date != cards[index - 1].date;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (showDivider)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  children: [
                    const Expanded(child: Divider()),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        formattedDate,
                        style: const TextStyle(
                          fontSize: 12,
                          color: PostoryColors.muted,
                        ),
                      ),
                    ),
                    const Expanded(child: Divider()),
                  ],
                ),
              ),
            MomentCardWidget(
              card: card,
              onTap: () => Navigator.of(context).pushNamed('/card/${card.id}'),
            ),
          ],
        );
      },
    );
  }
}

class CollectionBrowser extends StatefulWidget {
  const CollectionBrowser({super.key, required this.showStandaloneHeader});

  final bool showStandaloneHeader;

  @override
  State<CollectionBrowser> createState() => _CollectionBrowserState();
}

class _CollectionBrowserState extends State<CollectionBrowser> {
  String _view = 'month';

  @override
  Widget build(BuildContext context) {
    final grouped = <String, List<CollectionEntry>>{};
    for (final collection in collections) {
      grouped.putIfAbsent(collection.month, () => []).add(collection);
    }

    return Column(
      children: [
        if (widget.showStandaloneHeader)
          Container(
            width: double.infinity,
            color: PostoryColors.paper,
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Bộ sưu tập 📁',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: _SegmentButton(
                        label: '📅 Theo tháng',
                        selected: _view == 'month',
                        onTap: () => setState(() => _view = 'month'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _SegmentButton(
                        label: '🏷️ Chủ đề',
                        selected: _view == 'theme',
                        onTap: () => setState(() => _view = 'theme'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton.icon(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: PostoryColors.coral,
                        foregroundColor: Colors.white,
                      ),
                      icon: const Icon(Icons.add_rounded),
                      label: const Text('Tạo mới'),
                    ),
                  ],
                ),
              ],
            ),
          )
        else
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            child: Row(
              children: [
                Expanded(
                  child: _SegmentButton(
                    label: '📅 Theo tháng',
                    selected: _view == 'month',
                    onTap: () => setState(() => _view = 'month'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _SegmentButton(
                    label: '🏷️ Chủ đề',
                    selected: _view == 'theme',
                    onTap: () => setState(() => _view = 'theme'),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton.icon(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: PostoryColors.coral,
                    foregroundColor: Colors.white,
                  ),
                  icon: const Icon(Icons.add_rounded),
                  label: const Text('Tạo'),
                ),
              ],
            ),
          ),
        Expanded(
          child: _view == 'month'
              ? ListView(
                  padding: const EdgeInsets.fromLTRB(20, 18, 20, 16),
                  children: grouped.entries.map((entry) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 22),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Expanded(child: Divider()),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                ),
                                child: Text(
                                  entry.key,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: PostoryColors.muted,
                                  ),
                                ),
                              ),
                              const Expanded(child: Divider()),
                            ],
                          ),
                          const SizedBox(height: 12),
                          GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: entry.value.length,
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 12,
                                  mainAxisSpacing: 12,
                                  childAspectRatio: 0.92,
                                ),
                            itemBuilder: (context, index) {
                              final item = entry.value[index];
                              return InkWell(
                                onTap: () => Navigator.of(
                                  context,
                                ).pushNamed('/timeline'),
                                borderRadius: BorderRadius.circular(22),
                                child: Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    PostoryImage(
                                      imageRef: item.coverUrl,
                                      borderRadius: BorderRadius.circular(22),
                                    ),
                                    Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(22),
                                        gradient: const LinearGradient(
                                          colors: [
                                            Colors.transparent,
                                            Color(0xAA000000),
                                          ],
                                          begin: Alignment.topCenter,
                                          end: Alignment.bottomCenter,
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      left: 12,
                                      right: 12,
                                      bottom: 12,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            item.name,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          Text(
                                            '${item.count} kỷ niệm',
                                            style: const TextStyle(
                                              color: Colors.white70,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(20, 18, 20, 16),
                  itemCount: collections.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final item = collections[index];
                    return InkWell(
                      onTap: () => Navigator.of(context).pushNamed('/timeline'),
                      borderRadius: BorderRadius.circular(18),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: PostoryColors.mutedLight),
                        ),
                        child: Row(
                          children: [
                            SizedBox(
                              width: 56,
                              height: 56,
                              child: PostoryImage(
                                imageRef: item.coverUrl,
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.name,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleMedium,
                                  ),
                                  Text(
                                    '${item.count} kỷ niệm · ${item.month}',
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodySmall,
                                  ),
                                ],
                              ),
                            ),
                            const Icon(
                              Icons.chevron_right_rounded,
                              color: PostoryColors.mutedLight,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}

class _SettingsGroup extends StatelessWidget {
  const _SettingsGroup({required this.title, required this.items});

  final String title;
  final List<_SettingsItem> items;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(color: PostoryColors.muted, fontSize: 12),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: PostoryColors.mutedLight),
          ),
          child: Column(
            children: [
              for (var index = 0; index < items.length; index++) ...[
                if (index > 0) const Divider(height: 1),
                ListTile(
                  leading: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: PostoryColors.paper,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    alignment: Alignment.center,
                    child: Icon(
                      items[index].icon,
                      color: PostoryColors.teal,
                      size: 18,
                    ),
                  ),
                  title: Text(items[index].label),
                  subtitle: items[index].subtitle == null
                      ? null
                      : Text(items[index].subtitle!),
                  trailing: const Icon(
                    Icons.chevron_right_rounded,
                    color: PostoryColors.mutedLight,
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _SettingsItem {
  const _SettingsItem({required this.icon, required this.label, this.subtitle});

  final IconData icon;
  final String label;
  final String? subtitle;
}

class _ProfileStat extends StatelessWidget {
  const _ProfileStat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(value, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.actionLabel,
    required this.onPressed,
  });

  final String title;
  final String actionLabel;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(title, style: Theme.of(context).textTheme.titleLarge),
        const Spacer(),
        TextButton(
          onPressed: onPressed,
          child: Text(
            actionLabel,
            style: const TextStyle(color: PostoryColors.teal),
          ),
        ),
      ],
    );
  }
}

class _SegmentButton extends StatelessWidget {
  const _SegmentButton({
    required this.label,
    required this.selected,
    required this.onTap,
    this.compact = false,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: EdgeInsets.symmetric(vertical: compact ? 10 : 12),
        decoration: BoxDecoration(
          color: selected ? PostoryColors.teal : Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: PostoryColors.mutedLight),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : PostoryColors.muted,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            fontSize: compact ? 13 : 14,
          ),
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: PostoryColors.paper,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(label, style: const TextStyle(fontSize: 13)),
    );
  }
}
