import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../models/postory_models.dart';
import '../theme/postory_theme.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/common_widgets.dart';

class InboxScreen extends StatefulWidget {
  const InboxScreen({super.key});

  @override
  State<InboxScreen> createState() => _InboxScreenState();
}

class _InboxScreenState extends State<InboxScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final filtered = _query.trim().isEmpty
        ? mockConversations
        : mockConversations
              .where(
                (conversation) =>
                    conversation.user.name.toLowerCase().contains(
                      _query.toLowerCase(),
                    ) ||
                    conversation.lastMessage.toLowerCase().contains(
                      _query.toLowerCase(),
                    ),
              )
              .toList();
    final unread = mockConversations.fold<int>(
      0,
      (total, item) => total + item.unreadCount,
    );

    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: const PostoryBottomNav(currentRoute: '/inbox'),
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
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Tin nhắn 💬',
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          if (unread > 0)
                            Text(
                              '$unread tin chưa đọc',
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(color: PostoryColors.coral),
                            ),
                        ],
                      ),
                      const Spacer(),
                      IconButton(
                        onPressed: () {},
                        style: IconButton.styleFrom(
                          backgroundColor: PostoryColors.teal,
                        ),
                        icon: const Icon(
                          Icons.edit_outlined,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    onChanged: (value) => setState(() => _query = value),
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.search_rounded),
                      hintText: 'Tìm cuộc trò chuyện...',
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: filtered.isEmpty
                  ? const Center(
                      child: PostoryEmptyState(
                        emoji: '💌',
                        title: 'Không tìm thấy kết quả',
                        subtitle:
                            'Thử tìm với từ khóa khác hoặc bắt đầu cuộc trò chuyện mới',
                      ),
                    )
                  : ListView.separated(
                      itemCount: filtered.length,
                      separatorBuilder: (_, __) => const Divider(height: 1),
                      itemBuilder: (context, index) {
                        final conversation = filtered[index];
                        return InkWell(
                          onTap: () => Navigator.of(
                            context,
                          ).pushNamed('/chat/${conversation.id}'),
                          child: Container(
                            color: conversation.unreadCount > 0
                                ? const Color(0xFFFFFBF5)
                                : Colors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 16,
                            ),
                            child: Row(
                              children: [
                                Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    PostoryImage(
                                      imageRef: conversation.user.avatarUrl,
                                      width: 52,
                                      height: 52,
                                      borderRadius: BorderRadius.circular(999),
                                    ),
                                    if (conversation.isOnline)
                                      Positioned(
                                        right: 2,
                                        bottom: 2,
                                        child: Container(
                                          width: 12,
                                          height: 12,
                                          decoration: BoxDecoration(
                                            color: const Color(0xFF4CAF82),
                                            shape: BoxShape.circle,
                                            border: Border.all(
                                              color: Colors.white,
                                              width: 2,
                                            ),
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              conversation.user.name,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                fontWeight:
                                                    conversation.unreadCount > 0
                                                    ? FontWeight.w700
                                                    : FontWeight.w600,
                                              ),
                                            ),
                                          ),
                                          Text(
                                            conversation.lastTime,
                                            style: TextStyle(
                                              fontSize: 11,
                                              color:
                                                  conversation.unreadCount > 0
                                                  ? PostoryColors.coral
                                                  : const Color(0xFFC0C8D2),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 4),
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              conversation.lastMessage,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                fontSize: 13,
                                                color:
                                                    conversation.unreadCount > 0
                                                    ? PostoryColors.ink
                                                    : const Color(0xFF9BA3AF),
                                                fontWeight:
                                                    conversation.unreadCount > 0
                                                    ? FontWeight.w600
                                                    : FontWeight.w400,
                                              ),
                                            ),
                                          ),
                                          if (conversation.unreadCount > 0)
                                            Container(
                                              width: 22,
                                              height: 22,
                                              decoration: const BoxDecoration(
                                                color: PostoryColors.coral,
                                                shape: BoxShape.circle,
                                              ),
                                              alignment: Alignment.center,
                                              child: Text(
                                                conversation.unreadCount
                                                    .toString(),
                                                style: const TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 10,
                                                  fontWeight: FontWeight.w700,
                                                ),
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
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key, required this.conversationId});

  final String conversationId;

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  late List<ChatMessage> _messages;

  @override
  void initState() {
    super.initState();
    _messages = List<ChatMessage>.from(
      mockMessages[widget.conversationId] ?? const <ChatMessage>[],
    );
  }

  Conversation? get _conversation {
    for (final item in mockConversations) {
      if (item.id == widget.conversationId) {
        return item;
      }
    }
    return null;
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final text = _controller.text.trim();
    if (text.isEmpty) {
      return;
    }
    final now = TimeOfDay.now();
    setState(() {
      _messages = [
        ..._messages,
        ChatMessage(
          id: 'msg-${DateTime.now().millisecondsSinceEpoch}',
          senderId: currentUser.id,
          text: text,
          time: '${now.hour}:${now.minute.toString().padLeft(2, '0')}',
        ),
      ];
      _controller.clear();
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent + 120,
          duration: const Duration(milliseconds: 240),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final conversation = _conversation;
    if (conversation == null) {
      return Scaffold(
        backgroundColor: PostoryColors.background,
        body: Center(
          child: TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cuộc trò chuyện không tồn tại. Quay lại'),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF9F5EE),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Container(
              width: double.infinity,
              color: PostoryColors.paper,
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: IconButton.styleFrom(
                      backgroundColor: PostoryColors.teal.withOpacity(0.08),
                    ),
                    icon: const Icon(
                      Icons.arrow_back_rounded,
                      color: PostoryColors.teal,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      PostoryImage(
                        imageRef: conversation.user.avatarUrl,
                        width: 42,
                        height: 42,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      if (conversation.isOnline)
                        Positioned(
                          right: 1,
                          bottom: 1,
                          child: Container(
                            width: 11,
                            height: 11,
                            decoration: BoxDecoration(
                              color: const Color(0xFF4CAF82),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: PostoryColors.paper,
                                width: 2,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          conversation.user.name,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Text(
                          conversation.isOnline
                              ? 'Đang hoạt động'
                              : 'Không hoạt động',
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: conversation.isOnline
                                    ? const Color(0xFF4CAF82)
                                    : const Color(0xFF9BA3AF),
                              ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    style: IconButton.styleFrom(
                      backgroundColor: PostoryColors.teal.withOpacity(0.08),
                    ),
                    icon: const Icon(
                      Icons.more_horiz_rounded,
                      color: PostoryColors.teal,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
                itemCount: _messages.length,
                itemBuilder: (context, index) {
                  final message = _messages[index];
                  final isMe = message.senderId == currentUser.id;
                  final showAvatar =
                      !isMe &&
                      (index == 0 ||
                          _messages[index - 1].senderId != message.senderId);
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: isMe
                          ? MainAxisAlignment.end
                          : MainAxisAlignment.start,
                      children: [
                        if (!isMe)
                          SizedBox(
                            width: 32,
                            child: showAvatar
                                ? PostoryImage(
                                    imageRef: conversation.user.avatarUrl,
                                    width: 28,
                                    height: 28,
                                    borderRadius: BorderRadius.circular(999),
                                  )
                                : null,
                          ),
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 280),
                          child: Column(
                            crossAxisAlignment: isMe
                                ? CrossAxisAlignment.end
                                : CrossAxisAlignment.start,
                            children: [
                              if (message.cardThumb != null)
                                Container(
                                  margin: const EdgeInsets.only(bottom: 6),
                                  width: 200,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(18),
                                    border: Border.all(
                                      color: isMe
                                          ? PostoryColors.coral
                                          : PostoryColors.mutedLight,
                                      width: 1.8,
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(
                                        height: 116,
                                        width: double.infinity,
                                        child: PostoryImage(
                                          imageRef: message.cardThumb!,
                                          borderRadius:
                                              const BorderRadius.vertical(
                                                top: Radius.circular(16),
                                              ),
                                        ),
                                      ),
                                      if (message.cardCaption != null)
                                        Padding(
                                          padding: const EdgeInsets.all(10),
                                          child: Text(
                                            message.cardCaption!,
                                            style: const TextStyle(
                                              fontSize: 12,
                                              color: PostoryColors.ink,
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 11,
                                ),
                                decoration: BoxDecoration(
                                  color: isMe
                                      ? PostoryColors.teal
                                      : Colors.white,
                                  borderRadius: BorderRadius.only(
                                    topLeft: const Radius.circular(18),
                                    topRight: const Radius.circular(18),
                                    bottomLeft: Radius.circular(isMe ? 18 : 6),
                                    bottomRight: Radius.circular(isMe ? 6 : 18),
                                  ),
                                  boxShadow: const [
                                    BoxShadow(
                                      color: Color(0x12000000),
                                      blurRadius: 6,
                                      offset: Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Text(
                                  message.text,
                                  style: TextStyle(
                                    color: isMe
                                        ? Colors.white
                                        : PostoryColors.ink,
                                    height: 1.4,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 4,
                                ),
                                child: Text(
                                  message.time,
                                  style: const TextStyle(
                                    fontSize: 10,
                                    color: Color(0xFFC0C8D2),
                                  ),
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
            ),
            Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 18),
              child: SafeArea(
                top: false,
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () {},
                      style: IconButton.styleFrom(
                        backgroundColor: const Color(0xFFF4F6F8),
                      ),
                      icon: const Icon(
                        Icons.image_outlined,
                        color: Color(0xFF9BA3AF),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: _controller,
                        onChanged: (_) => setState(() {}),
                        minLines: 1,
                        maxLines: 4,
                        decoration: const InputDecoration(
                          hintText: 'Nhắn gì đó...',
                          filled: true,
                          fillColor: Color(0xFFF4F6F8),
                        ),
                        onSubmitted: (_) => _sendMessage(),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      onPressed: _controller.text.trim().isEmpty
                          ? null
                          : _sendMessage,
                      style: IconButton.styleFrom(
                        backgroundColor: _controller.text.trim().isEmpty
                            ? const Color(0xFFF4F6F8)
                            : PostoryColors.coral,
                      ),
                      icon: Icon(
                        Icons.send_rounded,
                        color: _controller.text.trim().isEmpty
                            ? const Color(0xFFC0C8D2)
                            : Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  String _filter = 'all';
  late List<AppNotification> _notifications = List<AppNotification>.from(
    mockNotifications,
  );

  int get _unreadCount => _notifications.where((item) => !item.isRead).length;

  void _markRead(String id) {
    setState(() {
      _notifications = _notifications
          .map((item) => item.id == id ? item.copyWith(isRead: true) : item)
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final displayed = _filter == 'unread'
        ? _notifications.where((item) => !item.isRead).toList()
        : _notifications;

    return Scaffold(
      backgroundColor: PostoryColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Container(
              width: double.infinity,
              color: PostoryColors.paper,
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Column(
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        style: IconButton.styleFrom(
                          backgroundColor: PostoryColors.teal.withOpacity(0.08),
                        ),
                        icon: const Icon(
                          Icons.arrow_back_rounded,
                          color: PostoryColors.teal,
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Icon(
                        Icons.notifications_none_rounded,
                        color: PostoryColors.teal,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Thông báo',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      if (_unreadCount > 0) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: PostoryColors.coral,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            '$_unreadCount mới',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                            ),
                          ),
                        ),
                      ],
                      const Spacer(),
                      if (_unreadCount > 0)
                        TextButton.icon(
                          onPressed: () => setState(() {
                            _notifications = _notifications
                                .map((item) => item.copyWith(isRead: true))
                                .toList();
                          }),
                          icon: const Icon(Icons.check_rounded, size: 14),
                          label: const Text('Đọc tất cả'),
                          style: TextButton.styleFrom(
                            foregroundColor: PostoryColors.teal,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: _FilterTab(
                          label: 'Tất cả',
                          selected: _filter == 'all',
                          onTap: () => setState(() => _filter = 'all'),
                        ),
                      ),
                      Expanded(
                        child: _FilterTab(
                          label: _unreadCount > 0
                              ? 'Chưa đọc ($_unreadCount)'
                              : 'Chưa đọc',
                          selected: _filter == 'unread',
                          onTap: () => setState(() => _filter = 'unread'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: displayed.isEmpty
                  ? const Center(
                      child: PostoryEmptyState(
                        emoji: '🔔',
                        title: 'Không có thông báo mới',
                        subtitle: 'Khi có tương tác mới sẽ hiện ở đây',
                      ),
                    )
                  : ListView.separated(
                      itemCount: displayed.length,
                      separatorBuilder: (_, __) => const Divider(height: 1),
                      itemBuilder: (context, index) {
                        final item = displayed[index];
                        final accent = _notificationAccent(item.type);
                        return InkWell(
                          onTap: () => _markRead(item.id),
                          child: Container(
                            color: item.isRead
                                ? Colors.white
                                : const Color(0xFFFFFBF5),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 16,
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    item.user != null
                                        ? PostoryImage(
                                            imageRef: item.user!.avatarUrl,
                                            width: 46,
                                            height: 46,
                                            borderRadius: BorderRadius.circular(
                                              999,
                                            ),
                                          )
                                        : Container(
                                            width: 46,
                                            height: 46,
                                            decoration: const BoxDecoration(
                                              color: PostoryColors.paper,
                                              shape: BoxShape.circle,
                                            ),
                                            alignment: Alignment.center,
                                            child: Text(
                                              _notificationIcon(item.type),
                                              style: const TextStyle(
                                                fontSize: 22,
                                              ),
                                            ),
                                          ),
                                    Positioned(
                                      right: -4,
                                      bottom: -4,
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 6,
                                          vertical: 3,
                                        ),
                                        decoration: BoxDecoration(
                                          color: accent,
                                          borderRadius: BorderRadius.circular(
                                            999,
                                          ),
                                          border: Border.all(
                                            color: Colors.white,
                                            width: 1.5,
                                          ),
                                        ),
                                        child: Text(
                                          _notificationLabel(item.type),
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 8,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.message,
                                        style: TextStyle(
                                          fontWeight: item.isRead
                                              ? FontWeight.w400
                                              : FontWeight.w600,
                                          height: 1.35,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        item.time,
                                        style: Theme.of(
                                          context,
                                        ).textTheme.bodySmall,
                                      ),
                                      if (item.type ==
                                              NotificationType.friendRequest &&
                                          !item.isRead) ...[
                                        const SizedBox(height: 10),
                                        Row(
                                          children: [
                                            FilledButton(
                                              onPressed: () =>
                                                  _markRead(item.id),
                                              style: FilledButton.styleFrom(
                                                backgroundColor:
                                                    PostoryColors.teal,
                                                foregroundColor: Colors.white,
                                              ),
                                              child: const Text('✓ Chấp nhận'),
                                            ),
                                            const SizedBox(width: 10),
                                            TextButton(
                                              onPressed: () =>
                                                  _markRead(item.id),
                                              child: const Text('Từ chối'),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                                Column(
                                  children: [
                                    if (item.cardThumb != null)
                                      SizedBox(
                                        width: 50,
                                        height: 50,
                                        child: PostoryImage(
                                          imageRef: item.cardThumb!,
                                          borderRadius: BorderRadius.circular(
                                            14,
                                          ),
                                        ),
                                      ),
                                    if (!item.isRead) ...[
                                      const SizedBox(height: 8),
                                      Container(
                                        width: 10,
                                        height: 10,
                                        decoration: const BoxDecoration(
                                          color: PostoryColors.coral,
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class FindFriendsScreen extends StatefulWidget {
  const FindFriendsScreen({super.key});

  @override
  State<FindFriendsScreen> createState() => _FindFriendsScreenState();
}

class _FindFriendsScreenState extends State<FindFriendsScreen> {
  String _query = '';
  late List<AppUser> _users = mockUsers.map((user) => user.copyWith()).toList();

  @override
  Widget build(BuildContext context) {
    final filtered = _query.isEmpty
        ? _users
        : _users
              .where(
                (user) =>
                    user.name.toLowerCase().contains(_query.toLowerCase()) ||
                    user.username.toLowerCase().contains(_query.toLowerCase()),
              )
              .toList();

    return Scaffold(
      backgroundColor: PostoryColors.background,
      appBar: AppBar(
        backgroundColor: PostoryColors.paper,
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        title: const Text('Tìm bạn bè 👥'),
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: PostoryColors.paper,
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 18),
            child: TextField(
              onChanged: (value) => setState(() => _query = value),
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search_rounded),
                hintText: 'Tìm theo tên hoặc username...',
              ),
            ),
          ),
          Expanded(
            child: filtered.isEmpty
                ? const Center(
                    child: PostoryEmptyState(
                      emoji: '🔍',
                      title: 'Không tìm thấy người dùng',
                      subtitle: 'Thử lại với tên hoặc username khác',
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: filtered.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final user = filtered[index];
                      final status = _friendStatus(user);
                      return Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: PostoryColors.mutedLight),
                        ),
                        child: Row(
                          children: [
                            PostoryImage(
                              imageRef: user.avatarUrl,
                              width: 48,
                              height: 48,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    user.name,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleMedium,
                                  ),
                                  Text(
                                    user.username,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodySmall,
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    user.bio,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Color(0xFFAAAAAA),
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    '${user.followersCount} người theo dõi · ${user.cardCount} thẻ',
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodySmall,
                                  ),
                                ],
                              ),
                            ),
                            OutlinedButton.icon(
                              onPressed: () {
                                setState(() {
                                  _users = _users.map((item) {
                                    if (item.id != user.id) {
                                      return item;
                                    }
                                    if (item.isFriend) {
                                      return item.copyWith(isFriend: false);
                                    }
                                    if (item.isPending) {
                                      return item.copyWith(isPending: false);
                                    }
                                    return item.copyWith(isPending: true);
                                  }).toList();
                                });
                              },
                              style: OutlinedButton.styleFrom(
                                backgroundColor: status.background,
                                foregroundColor: status.foreground,
                                side: BorderSide(
                                  color: status.border,
                                  width: 1.4,
                                ),
                              ),
                              icon: Icon(status.icon, size: 16),
                              label: Text(status.label),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _FriendStatus {
  const _FriendStatus({
    required this.label,
    required this.icon,
    required this.background,
    required this.foreground,
    required this.border,
  });

  final String label;
  final IconData icon;
  final Color background;
  final Color foreground;
  final Color border;
}

_FriendStatus _friendStatus(AppUser user) {
  if (user.isFriend) {
    return const _FriendStatus(
      label: 'Bạn bè',
      icon: Icons.check_circle_outline_rounded,
      background: PostoryColors.paper,
      foreground: PostoryColors.teal,
      border: PostoryColors.teal,
    );
  }
  if (user.isPending) {
    return const _FriendStatus(
      label: 'Chờ duyệt',
      icon: Icons.schedule_rounded,
      background: Colors.white,
      foreground: PostoryColors.golden,
      border: PostoryColors.golden,
    );
  }
  return const _FriendStatus(
    label: 'Kết bạn',
    icon: Icons.person_add_alt_1_rounded,
    background: PostoryColors.coral,
    foreground: Colors.white,
    border: PostoryColors.coral,
  );
}

String _notificationIcon(NotificationType type) {
  return switch (type) {
    NotificationType.reaction => '💌',
    NotificationType.friendRequest => '👥',
    NotificationType.friendAccepted => '✨',
    NotificationType.memory => '🕰️',
    NotificationType.message => '💬',
  };
}

String _notificationLabel(NotificationType type) {
  return switch (type) {
    NotificationType.reaction => 'Tương tác',
    NotificationType.friendRequest => 'Kết bạn',
    NotificationType.friendAccepted => 'Kết bạn',
    NotificationType.memory => 'Kỷ niệm',
    NotificationType.message => 'Tin nhắn',
  };
}

Color _notificationAccent(NotificationType type) {
  return switch (type) {
    NotificationType.reaction => PostoryColors.coral,
    NotificationType.friendRequest => PostoryColors.teal,
    NotificationType.friendAccepted => const Color(0xFF4CAF82),
    NotificationType.memory => PostoryColors.golden,
    NotificationType.message => const Color(0xFF7C6AF7),
  };
}

class _FilterTab extends StatelessWidget {
  const _FilterTab({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(top: 10, bottom: 12),
        child: Column(
          children: [
            Text(
              label,
              style: TextStyle(
                color: selected ? PostoryColors.teal : const Color(0xFF9BA3AF),
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              height: 3,
              width: selected ? 88 : 0,
              decoration: BoxDecoration(
                color: PostoryColors.coral,
                borderRadius: BorderRadius.circular(999),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
