import 'package:flutter/material.dart';
import 'package:project_okai/features/shop/screens/messenger/widgets/chat_list/chat_list_filters.dart';
import 'package:project_okai/features/shop/screens/messenger/widgets/chat_list/chat_list_item.dart';
import 'package:project_okai/features/shop/screens/messenger/widgets/chat_list/chat_options_menu.dart';
import 'package:project_okai/features/shop/screens/messenger/widgets/chat_list/chat_search_bar.dart';
import 'package:provider/provider.dart';
import 'package:project_okai/utils/constanst/colors.dart';
import 'package:project_okai/utils/helpers/helper_functions.dart';

import '../../controllers/chat_controller.dart';
import '../../models/chat_models.dart';

class ChatListScreen extends StatefulWidget {
  final Function(Conversation) onSelectConversation;

  const ChatListScreen({
    super.key,
    required this.onSelectConversation,
  });

  @override
  State<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _currentFilter = 'all';
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text;
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Conversation> _getFilteredAndSearchedConversations(ChatProvider chatProvider) {
    final filters = {
      'unread': (Conversation c) => c.unreadCount > 0,
      'pinned': (Conversation c) => c.isPinned,
    };

    List<Conversation> filteredList = (_currentFilter == 'all')
        ? chatProvider.conversations
        : chatProvider.conversations.where(filters[_currentFilter]!).toList();

    if (_searchQuery.isNotEmpty) {
      final query = _searchQuery.toLowerCase();
      return filteredList.where((conv) {
        final otherUser = conv.participants.firstWhere((p) => p.id != chatProvider.currentUser.id);
        return otherUser.name.toLowerCase().contains(query) ||
            conv.lastMessage.content.toLowerCase().contains(query);
      }).toList();
    }
    return filteredList;
  }

  @override
  Widget build(BuildContext context) {
    final chatProvider = context.watch<ChatProvider>();
    final conversations = _getFilteredAndSearchedConversations(chatProvider);
    final isDark = THelperFunctions.isDarkMode(context);
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: isDark ? TColors.dark : TColors.lightGrey,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            floating: true,
            pinned: true,
            elevation: 0,
            backgroundColor: isDark ? TColors.dark : TColors.white,
            surfaceTintColor: Colors.transparent,
            title: Text('Chat', style: theme.textTheme.headlineMedium),
            titleSpacing: 24,
          ),

          // Search and Filters
          SliverToBoxAdapter(
            child: Column(
              children: [
                const SizedBox(height: 10),
                ChatSearchBar(controller: _searchController),
                const SizedBox(height: 10),
                ChatListFilters(
                  currentFilter: _currentFilter,
                  onFilterChanged: (filter) {
                    setState(() {
                      _currentFilter = filter;
                    });
                  },
                ),
                const SizedBox(height: 10)
              ],
            ),
          ),

          // Chat List
          SliverList(
            delegate: SliverChildBuilderDelegate(
                  (context, index) {
                final conversation = conversations[index];
                return ChatListItem(
                  conversation: conversation,
                  onTap: () => widget.onSelectConversation(conversation),
                  onLongPress: () => showChatOptionsMenu(context, conversation),
                );
              },
              childCount: conversations.length,
            ),
          ),
          const SliverToBoxAdapter(
            child: SizedBox(height: 100),
          ),
        ],
      ),
    );
  }
}