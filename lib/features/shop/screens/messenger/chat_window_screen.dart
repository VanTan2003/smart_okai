import 'package:flutter/material.dart';
import 'package:project_okai/features/shop/screens/messenger/widgets/chat_screen/chat_app_bar_title.dart';
import 'package:project_okai/features/shop/screens/messenger/widgets/chat_screen/chat_message_list.dart';
import 'package:project_okai/features/shop/screens/messenger/widgets/chat_screen/message_input_bar.dart';
import 'package:provider/provider.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../common/widgets/appbar/appbar.dart';
import '../../../../utils/helpers/helper_functions.dart';
import '../../../../utils/constanst/colors.dart';
import '../../controllers/chat_controller.dart';
import '../../models/chat_models.dart';
import 'widgets/chat_screen/quick_actions.dart';

class ChatWindowScreen extends StatefulWidget {
  final Conversation conversation;
  final VoidCallback onBack;

  const ChatWindowScreen({
    super.key,
    required this.conversation,
    required this.onBack,
  });

  @override
  State<ChatWindowScreen> createState() => _ChatWindowScreenState();
}

class _ChatWindowScreenState extends State<ChatWindowScreen>
    with TickerProviderStateMixin {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final FocusNode _messageFocusNode = FocusNode();
  bool _showQuickActions = false;
  late AnimationController _quickActionsAnimationController;

  @override
  void initState() {
    super.initState();
    _quickActionsAnimationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToBottom(animated: false));
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    _messageFocusNode.dispose();
    _quickActionsAnimationController.dispose();
    super.dispose();
  }

  void _scrollToBottom({bool animated = true}) {
    if (_scrollController.hasClients) {
      final duration = animated ? const Duration(milliseconds: 300) : Duration.zero;
      final curve = animated ? Curves.easeOut : Curves.linear;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: duration,
        curve: curve,
      );
    }
  }

  void _toggleQuickActions() {
    setState(() {
      _showQuickActions = !_showQuickActions;
    });
    if (_showQuickActions) {
      _quickActionsAnimationController.forward();
      _messageFocusNode.unfocus();
    } else {
      _quickActionsAnimationController.reverse();
    }
  }

  void _handleSendMessage(MessageType type, String content, MessageData? data) {
    final chatProvider = Provider.of<ChatProvider>(context, listen: false);
    if (type == MessageType.text && content.trim().isEmpty) return;

    chatProvider.sendMessage(widget.conversation.id, content, type, data);

    if (type == MessageType.text) _messageController.clear();
    if (_showQuickActions) _toggleQuickActions();

    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToBottom());
  }

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFunctions.isDarkMode(context);
    final chatProvider = context.read<ChatProvider>();
    return Scaffold(
      backgroundColor: isDark ? TColors.dark : TColors.lightGrey,
      appBar: TAppBar(
        leadingIcon: Iconsax.arrow_left,
        leadingOnPressed: widget.onBack,
        title: ChatAppBarTitle(conversation: widget.conversation),
        acctions: [
          IconButton(onPressed: () {}, icon: const Icon(Iconsax.more)),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          // Chat Messages
          Expanded(
            child: GestureDetector(
              onTap: () {
                _messageFocusNode.unfocus();
                if (_showQuickActions) _toggleQuickActions();
              },
              child: ChatMessageList(scrollController: _scrollController),
            ),
          ),

          // Quick Actions
          AnimatedSize(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            child: _showQuickActions
                ? SlideTransition(
              position: Tween<Offset>(begin: const Offset(0, 1), end: Offset.zero)
                  .animate(CurvedAnimation(parent: _quickActionsAnimationController, curve: Curves.easeOut)),
              child: EnhancedQuickActions(
                onSendMessage: _handleSendMessage,
                onClose: _toggleQuickActions,                userRole: chatProvider.currentUser.role,
              ),
            )
                : const SizedBox.shrink(),
          ),

          MessageInputBar(
            controller: _messageController,
            focusNode: _messageFocusNode,
            onSendMessage: () => _handleSendMessage(MessageType.text, _messageController.text, null),
            onToggleQuickActions: _toggleQuickActions,
            isQuickActionsOpen: _showQuickActions,
          ),
        ],
      ),
    );
  }
}