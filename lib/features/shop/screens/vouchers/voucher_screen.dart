import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:project_okai/common/widgets/appbar/appbar.dart';
import 'package:project_okai/features/shop/controllers/voucher_controller.dart';
import 'package:project_okai/features/shop/models/voucher_model.dart';
import 'package:project_okai/utils/constanst/colors.dart';
import 'package:project_okai/utils/helpers/helper_functions.dart';

import '../../../dashboard/screen/ecommerce/widgets/promotion_card.dart';


class DiscoverVouchersScreen extends StatefulWidget {
  const DiscoverVouchersScreen({super.key});

  @override
  State<DiscoverVouchersScreen> createState() => _DiscoverVouchersScreenState();
}

class _DiscoverVouchersScreenState extends State<DiscoverVouchersScreen> with TickerProviderStateMixin {
  late final TabController _tabController;
  final voucherController = VoucherController.instance;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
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
        title: Text('Săn Voucher', style: Theme.of(context).textTheme.headlineSmall),
        showBackArrow: true,
      ),
      body: NestedScrollView(
        headerSliverBuilder: (_, innerBoxIsScrolled) {
          return [
            SliverAppBar(
              pinned: true,
              floating: true,
              automaticallyImplyLeading: false,
              backgroundColor: isDark ? TColors.dark : TColors.light,
              flexibleSpace: TabBar(
                dividerColor: Colors.transparent,
                controller: _tabController,
                isScrollable: false,
                indicatorColor: TColors.primary,
                labelColor: isDark ? TColors.white : TColors.primary,
                unselectedLabelColor: TColors.darkGrey,
                tabs: const [
                  Tab(text: 'Tất cả'),
                  Tab(text: 'Sắp hết hạn'),
                ],
              ),
            ),
          ];
        },
        body: Obx(
              () => TabBarView(
            controller: _tabController,
            children: [

              _VoucherList(
                isLoading: voucherController.isLoading.value,
                vouchers: voucherController.publicVouchers,
                controller: voucherController,
              ),

              _VoucherList(
                isLoading: voucherController.isLoading.value,
                vouchers: voucherController.expiringSoonVouchers,
                controller: voucherController,
                emptyMessage: 'Hiện không có voucher nào sắp hết hạn.',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _VoucherList extends StatelessWidget {
  final bool isLoading;
  final List<PromotionModel> vouchers;
  final VoucherController controller;
  final String? emptyMessage;

  const _VoucherList({
    required this.isLoading,
    required this.vouchers,
    required this.controller,
    this.emptyMessage,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading && vouchers.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (vouchers.isEmpty) {
      return _EmptyState(message: emptyMessage);
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16.0),
      itemCount: vouchers.length,
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (_, index) {
        final voucher = vouchers[index];
        return PromotionItemCard(
          promotion: voucher,
          controller: controller,
        );
      },
    );
  }
}

class _EmptyState extends StatelessWidget {
  final String? message;
  const _EmptyState({this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Iconsax.ticket_expired, size: 80, color: TColors.darkGrey.withOpacity(0.5)),
            const SizedBox(height: 16),
            Text(
              'Không tìm thấy voucher',
              style: Theme.of(context).textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              message ?? 'Hãy quay lại sau để nhận những ưu đãi hấp dẫn nhé!',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: TColors.darkGrey),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}