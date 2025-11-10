import 'package:flutter/material.dart';
import 'package:project_okai/features/device_automation/screens/add_device_screen/tabs/auto_search_tab.dart';
import 'package:project_okai/features/device_automation/screens/add_device_screen/tabs/manual_tab.dart';
import 'package:project_okai/features/device_automation/screens/add_device_screen/widgets/tab_button_widget.dart';
import '../../../../../../common/widgets/appbar/appbar.dart';
import '../../../../../../utils/constanst/colors.dart';
import '../../data/categories_data.dart';

class AddDeviceScreen extends StatefulWidget {
  const AddDeviceScreen({Key? key}) : super(key: key);

  @override
  State<AddDeviceScreen> createState() => _AddDeviceScreenState();
}

class _AddDeviceScreenState extends State<AddDeviceScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String selectedCategory = 'socket';
  final ScrollController _sidebarScrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _sidebarScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TColors.white,
      appBar: TAppBar(
        title: const Text('Thêm Thiết Bị'),
        showBackArrow: true,
        acctions: [
          IconButton(
            icon: const Icon(Icons.qr_code_scanner),
            onPressed: () {},
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            _buildTabButtons(),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  const AutoSearchTab(),
                  ManualTab(
                    categories: CategoriesData.getCategories(),
                    selectedCategory: selectedCategory,
                    onCategorySelected: (categoryId) {
                      setState(() {
                        selectedCategory = categoryId;
                      });
                    },
                    sidebarScrollController: _sidebarScrollController,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabButtons() {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: TabButtonWidget(
              title: 'Tự Động',
              icon: Icons.radar,
              isSelected: _tabController.index == 0,
              onTap: () => _tabController.animateTo(0),
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: TabButtonWidget(
              title: 'Thủ Công',
              icon: Icons.devices_other,
              isSelected: _tabController.index == 1,
              onTap: () => _tabController.animateTo(1),
            ),
          ),
        ],
      ),
    );
  }
}