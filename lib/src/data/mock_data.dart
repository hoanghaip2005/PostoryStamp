import '../models/postory_models.dart';

final AppUser currentUser = const AppUser(
  id: 'me',
  name: 'Linh Nguyễn',
  username: '@linhnguyen',
  avatarUrl:
      'https://images.unsplash.com/photo-1573912381880-59a77f95883b?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&w=200',
  bio: 'Lưu giữ từng khoảnh khắc nhỏ ✨',
  followersCount: 128,
  followingCount: 94,
  cardCount: 47,
);

final List<AppUser> mockUsers = const [
  AppUser(
    id: 'u1',
    name: 'Minh Trần',
    username: '@minhtravel',
    avatarUrl:
        'https://images.unsplash.com/photo-1745240261519-0b988d54d098?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&w=200',
    bio: 'Photographer & wanderer 📷',
    followersCount: 312,
    followingCount: 145,
    cardCount: 89,
    isFriend: true,
  ),
  AppUser(
    id: 'u2',
    name: 'Hà Phương',
    username: '@haphuong',
    avatarUrl:
        'https://images.unsplash.com/photo-1573912381880-59a77f95883b?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&w=200&fit=crop&h=200',
    bio: 'Yêu cà phê và hoàng hôn ☕',
    followersCount: 89,
    followingCount: 67,
    cardCount: 23,
    isFriend: true,
  ),
  AppUser(
    id: 'u3',
    name: 'Tuấn Anh',
    username: '@tuananh',
    avatarUrl:
        'https://images.unsplash.com/photo-1745240261519-0b988d54d098?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&w=200&sat=-50',
    bio: 'Hiker | Nature lover 🌿',
    followersCount: 204,
    followingCount: 188,
    cardCount: 61,
    isPending: true,
  ),
  AppUser(
    id: 'u4',
    name: 'Mai Anh',
    username: '@maianh.memo',
    avatarUrl:
        'https://images.unsplash.com/photo-1573912381880-59a77f95883b?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&w=200&sat=20',
    bio: 'Vintage soul 🎞️',
    followersCount: 156,
    followingCount: 120,
    cardCount: 38,
  ),
];

final List<MomentCard> mockCards = [
  MomentCard(
    id: 'c1',
    imageUrl:
        'https://images.unsplash.com/photo-1552225063-743926284120?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&w=600',
    cardType: CardType.postcard,
    caption: 'Mùa anh đào nở, Tokyo lại dịu dàng đến lạ 🌸',
    mood: '💫 Mộng mơ',
    location: 'Ueno Park, Tokyo',
    date: DateTime(2026, 3, 28),
    user: currentUser,
    reactions: const [
      CardReaction(emoji: '🌸', count: 14, reacted: true),
      CardReaction(emoji: '❤️', count: 8),
    ],
    collection: 'Japan 2026',
  ),
  MomentCard(
    id: 'c2',
    imageUrl:
        'https://images.unsplash.com/photo-1552317440-c1f19b391c33?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&w=600',
    cardType: CardType.stamp,
    caption: 'Sáng nay ngồi một mình, cà phê và sách 📖',
    mood: '😌 Bình yên',
    location: 'The Bookhouse Café, Hà Nội',
    date: DateTime(2026, 4, 1),
    user: currentUser,
    reactions: const [
      CardReaction(emoji: '☕', count: 22),
      CardReaction(emoji: '💙', count: 6),
    ],
    collection: 'Ngày thường',
  ),
  MomentCard(
    id: 'c3',
    imageUrl:
        'https://images.unsplash.com/photo-1582457192123-6bced83a4810?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&w=600',
    cardType: CardType.film,
    caption: 'Hoàng hôn biển cuối tuần, không cần nói thêm gì 🌅',
    mood: '🥹 Xúc động',
    location: 'Mũi Né, Bình Thuận',
    date: DateTime(2026, 3, 15),
    user: mockUsers[0],
    reactions: const [
      CardReaction(emoji: '🌅', count: 31),
      CardReaction(emoji: '❤️', count: 18),
    ],
    collection: 'Biển 2026',
  ),
  MomentCard(
    id: 'c4',
    imageUrl:
        'https://images.unsplash.com/photo-1673505413397-0cd0dc4f5854?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&w=600',
    cardType: CardType.ticket,
    caption: 'Lên núi một mình, tìm lại bản thân 🏔️',
    mood: '🍃 Thư thái',
    location: 'Fansipan, Lào Cai',
    date: DateTime(2026, 2, 20),
    user: mockUsers[0],
    reactions: const [
      CardReaction(emoji: '⛰️', count: 45),
      CardReaction(emoji: '🌿', count: 12),
    ],
    collection: 'Trekking',
  ),
  MomentCard(
    id: 'c5',
    imageUrl:
        'https://images.unsplash.com/photo-1740596261026-83a5f4ab68c8?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&w=600',
    cardType: CardType.passport,
    caption: 'Bánh mochi hoa anh đào, quà từ chuyến đi 🌺',
    mood: '😍 Yêu',
    location: 'Shibuya, Tokyo',
    date: DateTime(2026, 3, 30),
    user: mockUsers[1],
    reactions: const [
      CardReaction(emoji: '🍡', count: 19),
      CardReaction(emoji: '😍', count: 27),
    ],
    collection: 'Food Diary',
  ),
  MomentCard(
    id: 'c6',
    imageUrl:
        'https://images.unsplash.com/photo-1761344175797-047f049c9b32?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&w=600',
    cardType: CardType.film,
    caption: 'Mưa tháng tư, nhìn phố qua kính 🌧️',
    mood: '💫 Mộng mơ',
    location: 'Hà Nội',
    date: DateTime(2026, 4, 4),
    user: currentUser,
    reactions: const [
      CardReaction(emoji: '🌧️', count: 9),
      CardReaction(emoji: '💙', count: 5),
    ],
    note: 'Nhớ cái ngày mưa đầu tiên của năm ngoái cũng giống thế này...',
  ),
  MomentCard(
    id: 'c7',
    imageUrl:
        'https://images.unsplash.com/photo-1616340366593-280fd87e9c63?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&w=600',
    cardType: CardType.film,
    caption: 'Chụp film lần đầu tiên, đợi tráng ảnh hồi hộp lắm 🎞️',
    mood: '🌟 Kỳ diệu',
    location: 'Studio Analog, HCM',
    date: DateTime(2026, 1, 10),
    user: mockUsers[0],
    reactions: const [
      CardReaction(emoji: '🎞️', count: 38),
      CardReaction(emoji: '✨', count: 14),
    ],
    collection: 'Film Rolls',
  ),
];

final List<AppNotification> mockNotifications = [
  AppNotification(
    id: 'n1',
    type: NotificationType.reaction,
    user: mockUsers[0],
    message: 'Minh Trần đã react 🌸 vào Moment Card của bạn',
    time: '2 phút trước',
    isRead: false,
    cardThumb:
        'https://images.unsplash.com/photo-1552225063-743926284120?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&w=100',
  ),
  AppNotification(
    id: 'n2',
    type: NotificationType.friendRequest,
    user: mockUsers[2],
    message: 'Tuấn Anh đã gửi lời mời kết bạn',
    time: '1 giờ trước',
    isRead: false,
  ),
  AppNotification(
    id: 'n3',
    type: NotificationType.memory,
    message: '🕰️ Nhắc nhở: 1 năm trước hôm nay bạn có một kỷ niệm đẹp!',
    time: '3 giờ trước',
    isRead: true,
    cardThumb:
        'https://images.unsplash.com/photo-1582457192123-6bced83a4810?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&w=100',
  ),
  AppNotification(
    id: 'n4',
    type: NotificationType.friendAccepted,
    user: mockUsers[1],
    message: 'Hà Phương đã chấp nhận lời mời kết bạn của bạn ✨',
    time: 'Hôm qua',
    isRead: true,
  ),
  AppNotification(
    id: 'n5',
    type: NotificationType.message,
    user: mockUsers[0],
    message: 'Minh Trần đã nhắn: "Ảnh này đẹp quá! Chụp máy gì vậy?"',
    time: 'Hôm qua',
    isRead: true,
  ),
];

final List<CollectionEntry> collections = const [
  CollectionEntry(
    id: 'col1',
    name: 'Japan 2026',
    count: 12,
    coverUrl:
        'https://images.unsplash.com/photo-1552225063-743926284120?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&w=300',
    month: 'Tháng 3, 2026',
  ),
  CollectionEntry(
    id: 'col2',
    name: 'Ngày thường',
    count: 8,
    coverUrl:
        'https://images.unsplash.com/photo-1552317440-c1f19b391c33?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&w=300',
    month: 'Tháng 4, 2026',
  ),
  CollectionEntry(
    id: 'col3',
    name: 'Biển 2026',
    count: 5,
    coverUrl:
        'https://images.unsplash.com/photo-1582457192123-6bced83a4810?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&w=300',
    month: 'Tháng 3, 2026',
  ),
  CollectionEntry(
    id: 'col4',
    name: 'Film Rolls',
    count: 9,
    coverUrl:
        'https://images.unsplash.com/photo-1616340366593-280fd87e9c63?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&w=300',
    month: 'Tháng 1, 2026',
  ),
  CollectionEntry(
    id: 'col5',
    name: 'Food Diary',
    count: 14,
    coverUrl:
        'https://images.unsplash.com/photo-1740596261026-83a5f4ab68c8?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&w=300',
    month: 'Tháng 3, 2026',
  ),
  CollectionEntry(
    id: 'col6',
    name: 'Trekking',
    count: 7,
    coverUrl:
        'https://images.unsplash.com/photo-1673505413397-0cd0dc4f5854?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&w=300',
    month: 'Tháng 2, 2026',
  ),
];

const List<String> moods = [
  '😊 Vui',
  '😍 Yêu',
  '😌 Bình yên',
  '🥹 Xúc động',
  '🌟 Kỳ diệu',
  '🍃 Thư thái',
  '💫 Mộng mơ',
];

final List<Conversation> mockConversations = [
  Conversation(
    id: 'conv1',
    user: mockUsers[0],
    lastMessage: 'Ảnh này đẹp quá! Chụp máy gì vậy?',
    lastTime: '2 phút trước',
    unreadCount: 1,
    isOnline: true,
  ),
  Conversation(
    id: 'conv2',
    user: mockUsers[1],
    lastMessage: 'Hẹn cuối tuần này cùng chụp nhé 📷',
    lastTime: '1 giờ trước',
    unreadCount: 0,
    isOnline: true,
  ),
  Conversation(
    id: 'conv3',
    user: mockUsers[3],
    lastMessage: 'Bạn dùng film gì cho màu đẹp vậy?',
    lastTime: 'Hôm qua',
    unreadCount: 2,
    isOnline: false,
  ),
  Conversation(
    id: 'conv4',
    user: mockUsers[2],
    lastMessage: 'Chào bạn mới! Tôi thấy card của bạn rất thú vị ✨',
    lastTime: '2 ngày trước',
    unreadCount: 0,
    isOnline: false,
  ),
];

final Map<String, List<ChatMessage>> mockMessages = {
  'conv1': const [
    ChatMessage(
      id: 'm1',
      senderId: 'u1',
      text: 'Hey! Mình thấy card Tokyo của bạn 🌸',
      time: '10:20',
    ),
    ChatMessage(
      id: 'm2',
      senderId: 'me',
      text: 'Ừ mình mới đăng hôm qua đó, thích không?',
      time: '10:21',
    ),
    ChatMessage(
      id: 'm3',
      senderId: 'u1',
      text: 'Đẹp lắm luôn!',
      time: '10:21',
      cardThumb:
          'https://images.unsplash.com/photo-1552225063-743926284120?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&w=300',
      cardCaption: 'Mùa anh đào nở, Tokyo lại dịu dàng đến lạ 🌸',
    ),
    ChatMessage(
      id: 'm4',
      senderId: 'u1',
      text: 'Ảnh này đẹp quá! Chụp máy gì vậy?',
      time: '10:22',
    ),
  ],
  'conv2': const [
    ChatMessage(
      id: 'm1',
      senderId: 'me',
      text: 'Hà Phương ơi, cuối tuần này rảnh không?',
      time: 'Hôm qua',
    ),
    ChatMessage(
      id: 'm2',
      senderId: 'u2',
      text: 'Rảnh nè! Có gì không?',
      time: 'Hôm qua',
    ),
    ChatMessage(
      id: 'm3',
      senderId: 'me',
      text: 'Mình muốn đi chụp ảnh ở khu phố cổ 📷',
      time: 'Hôm qua',
    ),
    ChatMessage(
      id: 'm4',
      senderId: 'u2',
      text: 'Hẹn cuối tuần này cùng chụp nhé 📷',
      time: '1 giờ trước',
    ),
  ],
  'conv3': const [
    ChatMessage(
      id: 'm1',
      senderId: 'u4',
      text: 'Chào! Mình thấy roll film của bạn rất đẹp 🎞️',
      time: '2 ngày trước',
    ),
    ChatMessage(
      id: 'm2',
      senderId: 'me',
      text: 'Cảm ơn bạn nhiều! Mình dùng Kodak 400',
      time: '2 ngày trước',
    ),
    ChatMessage(
      id: 'm3',
      senderId: 'u4',
      text: 'Bạn dùng film gì cho màu đẹp vậy?',
      time: 'Hôm qua',
    ),
    ChatMessage(
      id: 'm4',
      senderId: 'u4',
      text: 'Mình cũng muốn thử chụp film 🌟',
      time: 'Hôm qua',
    ),
  ],
  'conv4': const [
    ChatMessage(
      id: 'm1',
      senderId: 'u3',
      text: 'Chào bạn mới! Tôi thấy card của bạn rất thú vị ✨',
      time: '2 ngày trước',
    ),
  ],
};

const List<CardTypeInfo> cardTypes = [
  CardTypeInfo(
    type: CardType.stamp,
    name: 'Stamp',
    description: 'Tem thư',
    detail:
        'Nhỏ gọn như một con tem sưu tầm, phù hợp với khoảnh khắc đời thường và check-in nhanh.',
    tags: ['Đời thường', 'Check-in', 'Lưu niệm'],
  ),
  CardTypeInfo(
    type: CardType.ticket,
    name: 'Ticket',
    description: 'Vé hành trình',
    detail:
        'Phong cách vé sự kiện giữ lại làm kỷ niệm, dành cho concert, du lịch và các trải nghiệm đặc biệt.',
    tags: ['Sự kiện', 'Du lịch', 'Hành trình'],
  ),
  CardTypeInfo(
    type: CardType.postcard,
    name: 'Postcard',
    description: 'Bưu thiếp',
    detail:
        'Thoáng và sáng như bưu thiếp gửi từ xa, dành cho ảnh phong cảnh và những khoảnh khắc muốn gửi gắm.',
    tags: ['Phong cảnh', 'Du lịch', 'Cảm xúc'],
  ),
  CardTypeInfo(
    type: CardType.passport,
    name: 'Passport',
    description: 'Hộ chiếu',
    detail:
        'Mang cảm giác dấu visa và trang hộ chiếu, dành cho check-in sân bay và các cột mốc hành trình.',
    tags: ['Sân bay', 'Cột mốc', 'Khám phá'],
  ),
  CardTypeInfo(
    type: CardType.film,
    name: 'Film',
    description: 'Cuộn phim',
    detail:
        'Hoài niệm như khung phim analog, dành cho chân dung, ảnh nhóm và những khoảnh khắc thiên về cảm xúc.',
    tags: ['Vintage', 'Tâm trạng', 'Chân dung'],
  ),
];

const List<String> galleryImages = [
  'https://images.unsplash.com/photo-1552225063-743926284120?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&w=400',
  'https://images.unsplash.com/photo-1552317440-c1f19b391c33?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&w=400',
  'https://images.unsplash.com/photo-1582457192123-6bced83a4810?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&w=400',
  'https://images.unsplash.com/photo-1673505413397-0cd0dc4f5854?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&w=400',
  'https://images.unsplash.com/photo-1740596261026-83a5f4ab68c8?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&w=400',
  'https://images.unsplash.com/photo-1761344175797-047f049c9b32?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&w=400',
  'https://images.unsplash.com/photo-1616340366593-280fd87e9c63?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&w=400',
  'https://images.unsplash.com/photo-1652345666875-99df6cd45b1f?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&w=400',
];
