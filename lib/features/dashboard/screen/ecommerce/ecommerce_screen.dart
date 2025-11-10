import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:project_okai/features/dashboard/screen/ecommerce/widgets/ecommerce_section_header.dart';
import 'package:project_okai/features/dashboard/screen/ecommerce/widgets/order_status_card.dart';
import 'package:project_okai/features/dashboard/screen/ecommerce/widgets/promotion_card.dart';
import '../../../../../../utils/constanst/responsive_size.dart';
import '../../../shop/controllers/voucher_controller.dart';
import '../../models/device_model.dart';
import 'widgets/message_card.dart';

class EcommerceScreen extends StatefulWidget {
  const EcommerceScreen({super.key});

  @override
  State<EcommerceScreen> createState() => _EcommerceScreenState();
}

class _EcommerceScreenState extends State<EcommerceScreen> with TickerProviderStateMixin {
  late AnimationController _staggerController;
  late List<Animation<double>> _itemAnimations;
  late List<Animation<Offset>> _slideAnimations;

  List<Message> _recentMessages = [
    Message(id: 1, sender: "Shop Điện tử ABC", message: "Đơn hàng #DH001 đã được giao cho đơn vị vận chuyển", time: "5 phút trước", unread: true, type: "order"),
    Message(id: 2, sender: "Shop Smart Home XYZ", message: "Cảm ơn bạn đã đánh giá 5 sao cho sản phẩm!", time: "1 giờ trước", unread: false, type: "review"),
  ];

  @override
  void initState() {
    super.initState();
    _staggerController = AnimationController(duration: const Duration(milliseconds: 1200), vsync: this);
    _itemAnimations = List.generate(4, (index) {
      return Tween<double>(begin: 0.0, end: 1.0).animate(CurvedAnimation(parent: _staggerController, curve: Interval(index * 0.1, 0.6 + (index * 0.1), curve: Curves.easeOut)));
    });
    _slideAnimations = List.generate(4, (index) {
      return Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(CurvedAnimation(parent: _staggerController, curve: Interval(index * 0.1, 0.6 + (index * 0.1), curve: Curves.easeOut)));
    });
    _staggerController.forward();
  }

  @override
  void dispose() {
    _staggerController.dispose();
    super.dispose();
  }

  void _markMessageAsRead(int messageId) {
    setState(() {
      _recentMessages = _recentMessages.map((msg) {
        if (msg.id == messageId) {
          return msg.copyWith(unread: false);
        }
        return msg;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    TResponsiveSize().init(context); // Khởi tạo helper
    final voucherController = VoucherController.instance;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SlideTransition(position: _slideAnimations[0], child: FadeTransition(opacity: _itemAnimations[0], child: const EcommerceSectionHeader())),
        SizedBox(height: TResponsiveSize.getSpacing(36)), // Responsive
        SlideTransition(position: _slideAnimations[1], child: FadeTransition(opacity: _itemAnimations[1], child: const OrderStatusCard())),
        SizedBox(height: TResponsiveSize.getSpacing(24)), // Responsive
        SlideTransition(
          position: _slideAnimations[2],
          child: FadeTransition(
            opacity: _itemAnimations[2],
            child: Obx(() {
              final promotions = voucherController.publicVouchers;
              return PromotionsCard(promotions: promotions, availableCoupons: promotions.length);
            }),
          ),
        ),
        SizedBox(height: TResponsiveSize.getSpacing(24)), // Responsive
        SlideTransition(
          position: _slideAnimations[3],
          child: FadeTransition(
            opacity: _itemAnimations[3],
            child: MessagesCard(recentMessages: _recentMessages, onMarkMessageAsRead: _markMessageAsRead),
          ),
        ),
      ],
    );
  }
}