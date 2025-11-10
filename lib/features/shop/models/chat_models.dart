enum UserRole { buyer, seller }

enum MessageType { text, image, product, order, offer, voucher, system }

enum MessageStatus { sending, sent, delivered, read }

enum OrderStatus { pending, confirmed, shipping, delivered, cancelled }

class User {
  final String id;
  final String name;
  final String avatar;
  final bool isOnline;
  final DateTime? lastSeen;
  final UserRole role;

  User({
    required this.id,
    required this.name,
    required this.avatar,
    this.isOnline = false,
    this.lastSeen,
    required this.role,
  });

  User copyWith({
    String? id,
    String? name,
    String? avatar,
    bool? isOnline,
    DateTime? lastSeen,
    UserRole? role,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      avatar: avatar ?? this.avatar,
      isOnline: isOnline ?? this.isOnline,
      lastSeen: lastSeen ?? this.lastSeen,
      role: role ?? this.role,
    );
  }
}

class Product {
  final String id;
  final String name;
  final double price;
  final double? originalPrice;
  final String image;
  final String shopName;
  final double rating;
  final int sold;

  Product({
    required this.id,
    required this.name,
    required this.price,
    this.originalPrice,
    required this.image,
    required this.shopName,
    required this.rating,
    required this.sold,
  });
}

class OrderItem {
  final Product product;
  final int quantity;
  final double price;

  OrderItem({
    required this.product,
    required this.quantity,
    required this.price,
  });
}

class Order {
  final String id;
  final List<OrderItem> items;
  final double total;
  final OrderStatus status;
  final DateTime createdAt;

  Order({
    required this.id,
    required this.items,
    required this.total,
    required this.status,
    required this.createdAt,
  });
}

class Offer {
  final double originalPrice;
  final double offerPrice;
  final String productId;

  Offer({
    required this.originalPrice,
    required this.offerPrice,
    required this.productId,
  });
}

enum VoucherType { percentage, absolute }

class Voucher {
  final String code;
  final String title;
  final String description;
  final double discount;
  final VoucherType type;
  final DateTime validUntil;
  final bool isPercentage;

  Voucher({
    required this.code,
    required this.title,
    required this.description,
    required this.discount,
    required this.type,
    required this.validUntil,
    required this.isPercentage,
  });
}


class MessageData {
  final Product? product;
  final Order? order;
  final Offer? offer;
  final Voucher? voucher;
  final List<String>? images;

  MessageData({
    this.product,
    this.order,
    this.offer,
    this.voucher,
    this.images,
  });
}

class Message {
  final String id;
  final String senderId;
  final String content;
  final MessageType type;
  final DateTime timestamp;
  final MessageStatus status;
  final MessageData? data;

  Message({
    required this.id,
    required this.senderId,
    required this.content,
    required this.type,
    required this.timestamp,
    this.status = MessageStatus.sending,
    this.data,
  });

  Message copyWith({
    String? id,
    String? senderId,
    String? content,
    MessageType? type,
    DateTime? timestamp,
    MessageStatus? status,
    MessageData? data,
  }) {
    return Message(
      id: id ?? this.id,
      senderId: senderId ?? this.senderId,
      content: content ?? this.content,
      type: type ?? this.type,
      timestamp: timestamp ?? this.timestamp,
      status: status ?? this.status,
      data: data ?? this.data,
    );
  }
}

class Conversation {
  final String id;
  final List<User> participants;
  final Message lastMessage;
  final int unreadCount;
  final bool isPinned;
  final bool isArchived;
  final DateTime updatedAt;

  Conversation({
    required this.id,
    required this.participants,
    required this.lastMessage,
    this.unreadCount = 0,
    this.isPinned = false,
    this.isArchived = false,
    required this.updatedAt,
  });

  Conversation copyWith({
    String? id,
    List<User>? participants,
    Message? lastMessage,
    int? unreadCount,
    bool? isPinned,
    bool? isArchived,
    DateTime? updatedAt,
  }) {
    return Conversation(
      id: id ?? this.id,
      participants: participants ?? this.participants,
      lastMessage: lastMessage ?? this.lastMessage,
      unreadCount: unreadCount ?? this.unreadCount,
      isPinned: isPinned ?? this.isPinned,
      isArchived: isArchived ?? this.isArchived,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class QuickReply {
  final String id;
  final String title;
  final String content;
  final String category;

  QuickReply({
    required this.id,
    required this.title,
    required this.content,
    required this.category,
  });
}

class FAQItem {
  final String id;
  final String question;
  final String answer;
  final String category;

  FAQItem({
    required this.id,
    required this.question,
    required this.answer,
    required this.category,
  });
}