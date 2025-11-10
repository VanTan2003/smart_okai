import 'dart:async';
import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import '../models/chat_models.dart';
import '../screens/messenger/data/mock_data.dart';

class ChatProvider with ChangeNotifier {
  List<Conversation> _conversations = [];
  List<User> _users = [];
  late User _currentUser;
  List<QuickReply> _quickReplies = [];
  List<Product> _products = [];
  Map<String, bool> _isTyping = {};
  Set<String> _onlineUsers = {};
  List<Message> _currentChatMessages = [];
  Timer? _typingTimer;
  Timer? _onlineStatusTimer;

  // Getters
  List<Conversation> get conversations => List.unmodifiable(_conversations);
  List<User> get users => List.unmodifiable(_users);
  User get currentUser => _currentUser;
  List<QuickReply> get quickReplies => List.unmodifiable(_quickReplies);
  List<Product> get products => List.unmodifiable(_products);
  Map<String, bool> get isTyping => Map.unmodifiable(_isTyping);
  Set<String> get onlineUsers => Set.unmodifiable(_onlineUsers);
  List<Message> get currentChatMessages => List.unmodifiable(_currentChatMessages);
  ChatProvider() {
    _initializeData();
    _startOnlineStatusSimulation();
  }

  void _initializeData() {
    _currentUser = mockCurrentUser;
    _conversations = getInitialConversations();
    _users = users;
    _products = products;
    _quickReplies = quickReplies;
    _onlineUsers = {'seller-1', 'buyer-1'};
    _currentChatMessages = List.from(messages);

    _sortConversations();

    notifyListeners();
  }

  void _startOnlineStatusSimulation() {
    _onlineStatusTimer = Timer.periodic(const Duration(seconds: 10), (timer) {
      final random = Random();
      final randomUser = _users[random.nextInt(_users.length)];
      final isCurrentlyOnline = _onlineUsers.contains(randomUser.id);
      
      // 30% chance to change online status
      if (random.nextDouble() < 0.3) {
        setUserOnline(randomUser.id, !isCurrentlyOnline);
      }
    });
  }

  // User actions
  void setUserOnline(String userId, bool isOnline) {
    final userIndex = _users.indexWhere((user) => user.id == userId);
    if (userIndex != -1) {
      _users[userIndex] = _users[userIndex].copyWith(
        isOnline: isOnline,
        lastSeen: isOnline ? null : DateTime.now(),
      );
      
      if (isOnline) {
        _onlineUsers.add(userId);
      } else {
        _onlineUsers.remove(userId);
      }
      
      notifyListeners();
    }
  }

  // Conversation actions
  void togglePinConversation(String conversationId) {
    final index = _conversations.indexWhere((conv) => conv.id == conversationId);
    if (index != -1) {
      _conversations[index] = _conversations[index].copyWith(
        isPinned: !_conversations[index].isPinned,
      );
      _sortConversations();
      notifyListeners();
    }
  }

  void markConversationUnread(String conversationId) {
    final index = _conversations.indexWhere((conv) => conv.id == conversationId);
    if (index != -1) {
      _conversations[index] = _conversations[index].copyWith(
        unreadCount: max(1, _conversations[index].unreadCount),
      );
      notifyListeners();
    }
  }

  void deleteConversation(String conversationId) {
    _conversations.removeWhere((conv) => conv.id == conversationId);
    notifyListeners();
  }

  void markMessagesRead(String conversationId) {
    final index = _conversations.indexWhere((conv) => conv.id == conversationId);
    if (index != -1) {
      _conversations[index] = _conversations[index].copyWith(unreadCount: 0);
      
      // Update message statuses to read
      for (int i = 0; i < _currentChatMessages.length; i++) {
        if (_currentChatMessages[i].senderId == _currentUser.id) {
          _currentChatMessages[i] = _currentChatMessages[i].copyWith(
            status: MessageStatus.read,
          );
        }
      }
      
      notifyListeners();
    }
  }

  void _sortConversations() {
    _conversations.sort((a, b) {
      if (a.isPinned && !b.isPinned) return -1;
      if (!a.isPinned && b.isPinned) return 1;
      return b.updatedAt.compareTo(a.updatedAt);
    });
  }

  // Message actions
  void sendMessage(String conversationId, String content, MessageType type, [MessageData? data]) {
    final newMessage = Message(
      id: 'msg-${DateTime.now().millisecondsSinceEpoch}-${const Uuid().v4().substring(0, 8)}',
      senderId: _currentUser.id,
      content: content,
      type: type,
      timestamp: DateTime.now(),
      status: MessageStatus.sending,
      data: data,
    );

    // Add to current chat messages
    _currentChatMessages.add(newMessage);

    // Update conversation
    final conversationIndex = _conversations.indexWhere((conv) => conv.id == conversationId);
    if (conversationIndex != -1) {
      _conversations[conversationIndex] = _conversations[conversationIndex].copyWith(
        lastMessage: newMessage,
        updatedAt: DateTime.now(),
      );
      _sortConversations();
    }

    notifyListeners();

    // Simulate message status updates
    _simulateMessageStatusUpdates(newMessage.id);

    // Trigger auto reply
    if (Random().nextDouble() < 0.7) {
      Future.delayed(const Duration(seconds: 1), () {
        simulateAutoReply(conversationId);
      });
    }
  }

  void _simulateMessageStatusUpdates(String messageId) {
    // Update to sent
    Future.delayed(const Duration(milliseconds: 500), () {
      _updateMessageStatus(messageId, MessageStatus.sent);
    });

    // Update to delivered
    Future.delayed(const Duration(seconds: 1), () {
      _updateMessageStatus(messageId, MessageStatus.delivered);
    });

    // Update to read
    Future.delayed(const Duration(seconds: 2), () {
      _updateMessageStatus(messageId, MessageStatus.read);
    });
  }

  void _updateMessageStatus(String messageId, MessageStatus status) {
    final messageIndex = _currentChatMessages.indexWhere((msg) => msg.id == messageId);
    if (messageIndex != -1) {
      _currentChatMessages[messageIndex] = _currentChatMessages[messageIndex].copyWith(
        status: status,
      );
      notifyListeners();
    }
  }

  void simulateAutoReply(String conversationId) {
    final conversation = _conversations.firstWhere((c) => c.id == conversationId);
    final otherUser = conversation.participants.firstWhere((p) => p.id != _currentUser.id);
    
    // Simulate typing
    setTyping(conversationId, true);

    final autoReplies = [
      'Cảm ơn bạn đã nhắn tin! Tôi sẽ trả lời sớm nhất có thể.',
      'Xin chào! Bạn cần hỗ trợ gì ạ?',
      'Sản phẩm này vẫn còn hàng ạ. Bạn quan tâm đến size nào?',
      'Shop có khuyến mãi đặc biệt hôm nay, bạn có muốn xem không?',
      'Cảm ơn bạn đã quan tâm! Mình sẽ gửi thêm thông tin cho bạn.',
    ];

    final randomReply = autoReplies[Random().nextInt(autoReplies.length)];

    // Simulate typing delay
    Future.delayed(Duration(seconds: 2 + Random().nextInt(3)), () {
      setTyping(conversationId, false);

      final replyMessage = Message(
        id: 'msg-${DateTime.now().millisecondsSinceEpoch}-auto',
        senderId: otherUser.id,
        content: randomReply,
        type: MessageType.text,
        timestamp: DateTime.now(),
        status: MessageStatus.read,
      );

      addMessage(conversationId, replyMessage);
    });
  }

  void addMessage(String conversationId, Message message) {
    _currentChatMessages.add(message);

    final conversationIndex = _conversations.indexWhere((conv) => conv.id == conversationId);
    if (conversationIndex != -1) {
      _conversations[conversationIndex] = _conversations[conversationIndex].copyWith(
        lastMessage: message,
        updatedAt: DateTime.now(),
        unreadCount: message.senderId == _currentUser.id 
            ? _conversations[conversationIndex].unreadCount 
            : _conversations[conversationIndex].unreadCount + 1,
      );
      _sortConversations();
    }

    notifyListeners();
  }

  void setTyping(String conversationId, bool isTyping) {
    _isTyping[conversationId] = isTyping;
    notifyListeners();

    if (isTyping) {
      _typingTimer?.cancel();
      _typingTimer = Timer(const Duration(seconds: 3), () {
        _isTyping[conversationId] = false;
        notifyListeners();
      });
    }
  }

  // Quick replies management
  void addQuickReply(QuickReply reply) {
    _quickReplies.add(reply);
    notifyListeners();
  }

  void updateQuickReply(QuickReply reply) {
    final index = _quickReplies.indexWhere((qr) => qr.id == reply.id);
    if (index != -1) {
      _quickReplies[index] = reply;
      notifyListeners();
    }
  }

  void deleteQuickReply(String replyId) {
    _quickReplies.removeWhere((qr) => qr.id == replyId);
    notifyListeners();
  }

  // Utility methods
  User? findUserById(String userId) {
    try {
      return _users.firstWhere((user) => user.id == userId);
    } catch (e) {
      return null;
    }
  }

  Conversation? findConversationById(String conversationId) {
    try {
      return _conversations.firstWhere((conv) => conv.id == conversationId);
    } catch (e) {
      return null;
    }
  }

  List<Conversation> searchConversations(String query) {
    if (query.isEmpty) return _conversations;
    
    return _conversations.where((conv) {
      final otherUser = conv.participants.firstWhere((p) => p.id != _currentUser.id);
      return otherUser.name.toLowerCase().contains(query.toLowerCase()) ||
          conv.lastMessage.content.toLowerCase().contains(query.toLowerCase());
    }).toList();
  }

  List<Conversation> filterConversations(String filter) {
    switch (filter) {
      case 'unread':
        return _conversations.where((conv) => conv.unreadCount > 0).toList();
      case 'pinned':
        return _conversations.where((conv) => conv.isPinned).toList();
      default:
        return _conversations;
    }
  }

  @override
  void dispose() {
    _typingTimer?.cancel();
    _onlineStatusTimer?.cancel();
    super.dispose();
  }
}