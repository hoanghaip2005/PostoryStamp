enum CardType { stamp, ticket, postcard, passport, film }

extension CardTypeX on CardType {
  String get slug => switch (this) {
    CardType.stamp => 'stamp',
    CardType.ticket => 'ticket',
    CardType.postcard => 'postcard',
    CardType.passport => 'passport',
    CardType.film => 'film',
  };

  String get label => switch (this) {
    CardType.stamp => 'Stamp',
    CardType.ticket => 'Ticket',
    CardType.postcard => 'Postcard',
    CardType.passport => 'Passport',
    CardType.film => 'Film',
  };

  String get emoji => switch (this) {
    CardType.stamp => '📮',
    CardType.ticket => '🎟️',
    CardType.postcard => '💌',
    CardType.passport => '📘',
    CardType.film => '🎞️',
  };
}

CardType cardTypeFromSlug(String? value) {
  return CardType.values.firstWhere(
    (type) => type.slug == value,
    orElse: () => CardType.postcard,
  );
}

enum NotificationType {
  reaction,
  friendRequest,
  friendAccepted,
  memory,
  message,
}

class AppUser {
  const AppUser({
    required this.id,
    required this.name,
    required this.username,
    required this.avatarUrl,
    required this.bio,
    required this.followersCount,
    required this.followingCount,
    required this.cardCount,
    this.isFriend = false,
    this.isPending = false,
  });

  final String id;
  final String name;
  final String username;
  final String avatarUrl;
  final String bio;
  final int followersCount;
  final int followingCount;
  final int cardCount;
  final bool isFriend;
  final bool isPending;

  AppUser copyWith({
    String? id,
    String? name,
    String? username,
    String? avatarUrl,
    String? bio,
    int? followersCount,
    int? followingCount,
    int? cardCount,
    bool? isFriend,
    bool? isPending,
  }) {
    return AppUser(
      id: id ?? this.id,
      name: name ?? this.name,
      username: username ?? this.username,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      bio: bio ?? this.bio,
      followersCount: followersCount ?? this.followersCount,
      followingCount: followingCount ?? this.followingCount,
      cardCount: cardCount ?? this.cardCount,
      isFriend: isFriend ?? this.isFriend,
      isPending: isPending ?? this.isPending,
    );
  }
}

class CardReaction {
  const CardReaction({
    required this.emoji,
    required this.count,
    this.reacted = false,
  });

  final String emoji;
  final int count;
  final bool reacted;

  CardReaction copyWith({String? emoji, int? count, bool? reacted}) {
    return CardReaction(
      emoji: emoji ?? this.emoji,
      count: count ?? this.count,
      reacted: reacted ?? this.reacted,
    );
  }
}

class MomentCard {
  const MomentCard({
    required this.id,
    required this.imageUrl,
    required this.cardType,
    required this.caption,
    required this.mood,
    required this.location,
    required this.date,
    required this.user,
    required this.reactions,
    this.collection,
    this.isPrivate = false,
    this.note,
  });

  final String id;
  final String imageUrl;
  final CardType cardType;
  final String caption;
  final String mood;
  final String location;
  final DateTime date;
  final AppUser user;
  final List<CardReaction> reactions;
  final String? collection;
  final bool isPrivate;
  final String? note;
}

class AppNotification {
  const AppNotification({
    required this.id,
    required this.type,
    required this.message,
    required this.time,
    required this.isRead,
    this.user,
    this.cardThumb,
  });

  final String id;
  final NotificationType type;
  final AppUser? user;
  final String message;
  final String time;
  final bool isRead;
  final String? cardThumb;

  AppNotification copyWith({
    String? id,
    NotificationType? type,
    AppUser? user,
    String? message,
    String? time,
    bool? isRead,
    String? cardThumb,
  }) {
    return AppNotification(
      id: id ?? this.id,
      type: type ?? this.type,
      user: user ?? this.user,
      message: message ?? this.message,
      time: time ?? this.time,
      isRead: isRead ?? this.isRead,
      cardThumb: cardThumb ?? this.cardThumb,
    );
  }
}

class CollectionEntry {
  const CollectionEntry({
    required this.id,
    required this.name,
    required this.count,
    required this.coverUrl,
    required this.month,
  });

  final String id;
  final String name;
  final int count;
  final String coverUrl;
  final String month;
}

class Conversation {
  const Conversation({
    required this.id,
    required this.user,
    required this.lastMessage,
    required this.lastTime,
    required this.unreadCount,
    this.isOnline = false,
  });

  final String id;
  final AppUser user;
  final String lastMessage;
  final String lastTime;
  final int unreadCount;
  final bool isOnline;
}

class ChatMessage {
  const ChatMessage({
    required this.id,
    required this.senderId,
    required this.text,
    required this.time,
    this.cardThumb,
    this.cardCaption,
  });

  final String id;
  final String senderId;
  final String text;
  final String time;
  final String? cardThumb;
  final String? cardCaption;
}

class CardTypeInfo {
  const CardTypeInfo({
    required this.type,
    required this.name,
    required this.description,
    required this.detail,
    required this.tags,
  });

  final CardType type;
  final String name;
  final String description;
  final String detail;
  final List<String> tags;
}
