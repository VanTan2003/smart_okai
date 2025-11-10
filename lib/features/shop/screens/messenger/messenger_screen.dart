import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/chat_controller.dart';
import '../../models/chat_models.dart';
import 'chat_list_screen.dart';
import 'chat_window_screen.dart';

class MessengerScreen extends StatefulWidget {
  const MessengerScreen({super.key});
  @override
  State<MessengerScreen> createState() => _MessengerScreenState();
}

class _MessengerScreenState extends State<MessengerScreen> {
  Conversation? _selectedConversation;
  void _selectConversation(Conversation conversation) {
    setState(() {
      _selectedConversation = conversation;
    });
  }
  void _unselectConversation() {
    setState(() {
      _selectedConversation = null;
    });
  }
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ChatProvider(),
      child: Scaffold(
        body: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          transitionBuilder: (child, animation) {
            return SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(1.0, 0.0),
                end: Offset.zero,
              ).animate(animation),
              child: child,
            );
          },
          child: _selectedConversation == null
              ? ChatListScreen(
            key: const ValueKey('ChatList'),
            onSelectConversation: _selectConversation,
          )
              : ChatWindowScreen(
            key: ValueKey(_selectedConversation!.id),
            conversation: _selectedConversation!,
            onBack: _unselectConversation,
          ),
        ),
      ),
    );
  }
}