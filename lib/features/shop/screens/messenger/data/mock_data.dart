import '../../../models/chat_models.dart';

final User mockCurrentUser = User(
  id: 'user-1',
  name: 'Người dùng hiện tại',
  avatar: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=150&h=150&fit=crop&crop=face',
  isOnline: true,
  role: UserRole.buyer,
);

final List<User> users = [
  User(
    id: 'seller-1',
    name: 'Shop Điện Tử ABC',
    avatar: 'https://images.unsplash.com/photo-1560472354-b33ff0c44a43?w=150&h=150&fit=crop',
    isOnline: true,
    role: UserRole.seller,
  ),
  User(
    id: 'seller-2',
    name: 'Thời Trang XYZ',
    avatar: 'https://images.unsplash.com/photo-1441986300917-64674bd600d8?w=150&h=150&fit=crop',
    isOnline: false,
    lastSeen: DateTime.now().subtract(const Duration(minutes: 30)),
    role: UserRole.seller,
  ),
  User(
    id: 'buyer-1',
    name: 'Nguyễn Văn A',
    avatar: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150&h=150&fit=crop&crop=face',
    isOnline: true,
    role: UserRole.buyer,
  ),
  User(
    id: 'seller-3',
    name: 'Mỹ Phẩm Beauty Store',
    avatar: 'https://images.unsplash.com/photo-1580489944761-15a19d654956?w=150&h=150&fit=crop',
    isOnline: false,
    lastSeen: DateTime.now().subtract(const Duration(hours: 2)),
    role: UserRole.seller,
  ),
  User(
    id: 'seller-4',
    name: 'Giày Dép Sport Zone',
    avatar: 'https://images.unsplash.com/photo-1556909114-f6e7ad7d3136?w=150&h=150&fit=crop',
    isOnline: true,
    role: UserRole.seller,
  ),
  User(
    id: 'system',
    name: 'Thông báo Shopee',
    avatar: 'https://images.unsplash.com/photo-1611224923853-80b023f02d71?w=150&h=150&fit=crop',
    isOnline: true,
    role: UserRole.seller,
  ),
];

final List<Product> products = [
  Product(
    id: 'product-1',
    name: 'PIN Xe Máy Điện 60V 62AH NCM – Klara A2 2019 kèm sạc 8A',
    price: 15500000,
    originalPrice: 17500000,
    image: 'https://evbattery.vn/wp-content/uploads/2025/02/005-60V-62AH-NCM-Klara-A2-2019-1-247x247.jpg',
    shopName: 'Okai Smart',
    rating: 4.8,
    sold: 1234,
  ),
  Product(
    id: 'product-2',
    name: 'Áo thun cotton 100% form rộng unisex',
    price: 129000,
    originalPrice: 199000,
    image: 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=300&h=300&fit=crop',
    shopName: 'Thời Trang XYZ',
    rating: 4.5,
    sold: 8567,
  ),
  Product(
    id: 'product-3',
    name: 'Kem dưỡng da Vitamin C - 50ml',
    price: 299000,
    originalPrice: 399000,
    image: 'https://images.unsplash.com/photo-1556228578-8c89e6adf883?w=300&h=300&fit=crop',
    shopName: 'Mỹ Phẩm Beauty Store',
    rating: 4.7,
    sold: 2341,
  ),
  Product(
    id: 'product-4',
    name: 'Giày sneaker Nike Air Force 1',
    price: 2890000,
    originalPrice: 3200000,
    image: 'https://images.unsplash.com/photo-1549298916-b41d501d3772?w=300&h=300&fit=crop',
    shopName: 'Giày Dép Sport Zone',
    rating: 4.9,
    sold: 567,
  ),
  Product(
    id: 'product-5',
    name: 'Túi xách nữ da thật cao cấp',
    price: 890000,
    originalPrice: 1200000,
    image: 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=300&h=300&fit=crop',
    shopName: 'Thời Trang XYZ',
    rating: 4.6,
    sold: 892,
  ),
  Product(
    id: 'product-6',
    name: 'MacBook Air M2 13inch 8GB/256GB',
    price: 27990000,
    originalPrice: 30990000,
    image: 'https://images.unsplash.com/photo-1541807084-5c52b6b3adef?w=300&h=300&fit=crop',
    shopName: 'Shop Điện Tử ABC',
    rating: 4.8,
    sold: 456,
  ),
];

final List<Order> orders = [
  Order(
    id: 'order-1',
    items: [
      OrderItem(
        product: products[0],
        quantity: 1,
        price: 29990000,
      ),
    ],
    total: 29990000,
    status: OrderStatus.shipping,
    createdAt: DateTime.now().subtract(const Duration(days: 1)),
  ),
  Order(
    id: 'order-2',
    items: [
      OrderItem(
        product: products[1],
        quantity: 2,
        price: 129000,
      ),
      OrderItem(
        product: products[4],
        quantity: 1,
        price: 890000,
      ),
    ],
    total: 1148000,
    status: OrderStatus.delivered,
    createdAt: DateTime.now().subtract(const Duration(days: 7)),
  ),
];

final List<Message> messages = [
  Message(
    id: 'msg-1',
    senderId: mockCurrentUser.id,
    content: 'Chào shop, sản phẩm này còn hàng không ạ?',
    type: MessageType.text,
    timestamp: DateTime.now().subtract(const Duration(minutes: 10)),
    status: MessageStatus.read,
  ),
  Message(
    id: 'msg-2',
    senderId: 'seller-1',
    content: 'Chào bạn! Sản phẩm vẫn còn hàng ạ. Bạn muốn đặt mấy chiếc?',
    type: MessageType.text,
    timestamp: DateTime.now().subtract(const Duration(minutes: 8)),
    status: MessageStatus.read,
  ),
  Message(
    id: 'msg-3',
    senderId: 'seller-1',
    content: '',
    type: MessageType.product,
    timestamp: DateTime.now().subtract(const Duration(minutes: 7)),
    status: MessageStatus.read,
    data: MessageData(product: products[0]),
  ),
  Message(
    id: 'msg-4',
    senderId: mockCurrentUser.id,
    content: 'Bạn có thể giảm giá được không? Mình mua ngay',
    type: MessageType.text,
    timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
    status: MessageStatus.read,
  ),
  Message(
    id: 'msg-5',
    senderId: mockCurrentUser.id,
    content: '',
    type: MessageType.offer,
    timestamp: DateTime.now().subtract(const Duration(minutes: 4)),
    status: MessageStatus.delivered,
    data: MessageData(
      offer: Offer(
        originalPrice: 29990000,
        offerPrice: 28000000,
        productId: 'product-1',
      ),
    ),
  ),
  Message(
    id: 'msg-6',
    senderId: 'seller-1',
    content: '',
    type: MessageType.voucher,
    timestamp: DateTime.now().subtract(const Duration(minutes: 2)),
    status: MessageStatus.sent,
    data: MessageData(
      voucher: Voucher(
        code: 'SAVE500K',
        discount: 500000,
        validUntil: DateTime.now().add(const Duration(days: 7)),
        title: 'Voucher Giảm 500K',
        description: 'Áp dụng cho đơn hàng từ 5.000.000đ',
        type: VoucherType.absolute, isPercentage: false,
      ),
    ),
  ),
];

List<Conversation> getInitialConversations() {
  return [
    Conversation(
      id: 'conv-1',
      participants: [mockCurrentUser, users[0]],
      lastMessage: messages.last,
      unreadCount: 1,
      isPinned: true,
      isArchived: false,
      updatedAt: DateTime.now().subtract(const Duration(minutes: 2)),
    ),
    Conversation(
      id: 'conv-2',
      participants: [mockCurrentUser, users[1]],
      lastMessage: Message(
        id: 'msg-last-2',
        senderId: 'seller-2',
        content: 'Cảm ơn bạn đã mua hàng! Đơn hàng đang được chuẩn bị',
        type: MessageType.text,
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        status: MessageStatus.read,
      ),
      unreadCount: 0,
      isPinned: false,
      isArchived: false,
      updatedAt: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    Conversation(
      id: 'conv-3',
      participants: [mockCurrentUser, users[2]],
      lastMessage: Message(
        id: 'msg-last-3',
        senderId: 'buyer-1',
        content: 'Bạn bán cái này còn không?',
        type: MessageType.text,
        timestamp: DateTime.now().subtract(const Duration(hours: 5)),
        status: MessageStatus.delivered,
      ),
      unreadCount: 3,
      isPinned: false,
      isArchived: false,
      updatedAt: DateTime.now().subtract(const Duration(hours: 5)),
    ),
    Conversation(
      id: 'conv-4',
      participants: [mockCurrentUser, users[3]],
      lastMessage: Message(
        id: 'msg-last-4',
        senderId: 'seller-3',
        content: 'Sản phẩm mới về nhiều màu đẹp lắm ạ!',
        type: MessageType.text,
        timestamp: DateTime.now().subtract(const Duration(hours: 8)),
        status: MessageStatus.read,
      ),
      unreadCount: 0,
      isPinned: false,
      isArchived: false,
      updatedAt: DateTime.now().subtract(const Duration(hours: 8)),
    ),
    Conversation(
      id: 'conv-5',
      participants: [mockCurrentUser, users[4]],
      lastMessage: Message(
        id: 'msg-last-5',
        senderId: 'seller-4',
        content: 'Size 42 vẫn còn hàng bạn nhé!',
        type: MessageType.text,
        timestamp: DateTime.now().subtract(const Duration(hours: 12)),
        status: MessageStatus.read,
      ),
      unreadCount: 2,
      isPinned: false,
      isArchived: false,
      updatedAt: DateTime.now().subtract(const Duration(hours: 12)),
    ),
    Conversation(
      id: 'conv-6',
      participants: [mockCurrentUser, users[5]],
      lastMessage: Message(
        id: 'msg-system',
        senderId: 'system',
        content: 'Bạn có 1 voucher mới từ Shop Điện Tử ABC',
        type: MessageType.system,
        timestamp: DateTime.now().subtract(const Duration(days: 1)),
        status: MessageStatus.read,
      ),
      unreadCount: 0,
      isPinned: false,
      isArchived: false,
      updatedAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
  ];
}


final List<QuickReply> quickReplies = [
  QuickReply(
    id: 'qr-1',
    title: 'Chào hỏi',
    content: 'Xin chào! Cảm ơn bạn đã quan tâm đến sản phẩm của shop ❤️',
    category: 'greeting',
  ),
  QuickReply(
    id: 'qr-2',
    title: 'Hỏi thông tin',
    content: 'Bạn cần thêm thông tin gì về sản phẩm này ạ?',
    category: 'info',
  ),
  QuickReply(
    id: 'qr-3',
    title: 'Xác nhận đơn hàng',
    content: 'Shop đã nhận được đơn hàng của bạn và sẽ xử lý trong 24h ạ!',
    category: 'order',
  ),
  QuickReply(
    id: 'qr-4',
    title: 'Vận chuyển',
    content: 'Đơn hàng của bạn đang được vận chuyển. Dự kiến nhận hàng trong 2-3 ngày ạ!',
    category: 'shipping',
  ),
  QuickReply(
    id: 'qr-5',
    title: 'Cảm ơn',
    content: 'Cảm ơn bạn đã mua hàng! Chúc bạn sử dụng sản phẩm vui vẻ ạ!',
    category: 'thanks',
  ),
  QuickReply(
    id: 'qr-6',
    title: 'Bảo hành',
    content: 'Tất cả sản phẩm đều có bảo hành chính hãng 12 tháng từ ngày mua ạ.',
    category: 'warranty',
  ),
  QuickReply(
    id: 'qr-7',
    title: 'Hướng dẫn đặt hàng',
    content: 'Bạn thêm sản phẩm vào giỏ hàng và làm theo hướng dẫn để hoàn tất đơn hàng nhé!',
    category: 'guide',
  ),
  QuickReply(
    id: 'qr-8',
    title: 'Khuyến mãi',
    content: 'Shop đang có chương trình giảm giá 20% cho đơn hàng từ 500k. Mã: SALE20',
    category: 'promotion',
  ),
];

final List<FAQItem> faqData = [
  FAQItem(
    id: 'faq-1',
    question: 'Sản phẩm có bảo hành không?',
    answer: 'Tất cả sản phẩm của shop đều có bảo hành chính hãng 12 tháng.',
    category: 'warranty',
  ),
  FAQItem(
    id: 'faq-2',
    question: 'Thời gian giao hàng bao lâu?',
    answer: 'Đơn hàng trong nội thành sẽ được giao trong 1-2 ngày, ngoại thành 2-3 ngày.',
    category: 'shipping',
  ),
  FAQItem(
    id: 'faq-3',
    question: 'Có thể đổi trả hàng không?',
    answer: 'Shop hỗ trợ đổi trả trong 7 ngày nếu sản phẩm lỗi từ nhà sản xuất.',
    category: 'return',
  ),
  FAQItem(
    id: 'faq-4',
    question: 'Có hỗ trợ trả góp không?',
    answer: 'Shop hỗ trợ trả góp 0% qua thẻ tín dụng và các ứng dụng BNPL.',
    category: 'payment',
  ),
  FAQItem(
    id: 'faq-5',
    question: 'Làm sao để kiểm tra đơn hàng?',
    answer: 'Bạn có thể kiểm tra trạng thái đơn hàng trong mục "Đơn hàng của tôi" trên app.',
    category: 'order',
  ),
];