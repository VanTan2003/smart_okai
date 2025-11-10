import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_okai/features/shop/controllers/order_controller.dart';
import 'package:project_okai/features/shop/screens/order/widgets/order_list.dart';
import 'package:project_okai/utils/helpers/helper_functions.dart';
import '../../../../common/widgets/appbar/appbar.dart';
import '../../../../utils/constanst/colors.dart';
import '../../../../utils/constanst/enums.dart';
import '../../../../utils/constanst/sizes.dart';

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> with TickerProviderStateMixin {
  late TabController _tabController;
  final OrderController orderController = OrderController.instance;
  final List<OrderStatus?> statuses = [
    OrderStatus.pending, OrderStatus.awaitingPickup, OrderStatus.shipping,
    OrderStatus.delivering, OrderStatus.delivered, OrderStatus.reviewing,
    OrderStatus.cancelled, OrderStatus.returned
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: statuses.length, vsync: this);

    orderController.filterOrdersByStatus(OrderStatus.pending);

    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        orderController.filterOrdersByStatus(statuses[_tabController.index]);
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFunctions.isDarkMode(context);
    return Scaffold(
      appBar: TAppBar(
        title: Text('tOrder'.tr, style: Theme.of(context).textTheme.headlineSmall),
        showBackArrow: true,
      ),
      body: Column(
        children: [
          Material(
            color: isDark ? TColors.dark : TColors.light,
            child:TabBar(
              controller: _tabController,
              isScrollable: true,
              dividerColor: Colors.transparent,
              tabs: statuses.map((status) {
                return Tab(text: status?.orderStatusText);
              }).toList(),
            ),
          ),
          const SizedBox(height: TSizes.defaultSpace),
          const Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(TSizes.defaultSpace),
              child: TOrderListItems(),
            ),
          ),
        ],
      ),
    );
  }
}
