import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:project_okai/features/shop/screens/homes/widgets/device_card.dart';
import 'package:project_okai/features/shop/screens/homes/widgets/helpfont.dart';
import 'package:project_okai/features/shop/screens/homes/widgets/promo_slider3.dart';
import '../../../../utils/constanst/colors.dart';
import '../../../../utils/constanst/sizes.dart';
import '../../../../utils/helpers/helper_functions.dart';
import 'add_device/add_device.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final isDarkMode = THelperFunctions.isDarkMode(context);

    return Scaffold(
      backgroundColor: isDarkMode ? TColors.dark : TColors.light,
      body: SafeArea(
        child: Column(
          children: [
            _buildCustomAppBar(isDarkMode),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: Responsive.formPadding(context),
                  child: Column(
                    children: [
                      SizedBox(height: Responsive.h(context, TSizes.spaceBtwSections / 2.5)),
                      Text(
                        'tHomeWelcome'.tr,
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontSize: Responsive.font(context, 20),
                          fontWeight: FontWeight.w600,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: Responsive.h(context, TSizes.spaceBtwSections - 8)),
                      const TPromoSlider3(),
                      SizedBox(height: Responsive.h(context, TSizes.spaceBtwSections + 7)),
                      Text(
                        'tHomeAppName'.tr,
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontSize: Responsive.font(context, 20),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        'tHomeWhatsNew'.tr,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontSize: Responsive.font(context, 14),
                        ),
                      ),
                      SizedBox(height: Responsive.h(context, 40)),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'tHomeDeviceControl'.tr,
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontSize: Responsive.font(context, 18),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      SizedBox(height: Responsive.h(context, 20)),
                      const DeviceCard(),
                      SizedBox(height: Responsive.h(context, 80)),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            builder: (context) => Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: const Icon(Icons.add),
                  title: Text('tHomeAddNewDevice'.tr),
                  onTap: () {
                    Navigator.of(context).pop();
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return const AddDeviceDialog();
                      },
                    );
                  },
                ),

                ListTile(
                  leading: const Icon(Icons.rule),
                  title: Text('tHomeManageCommands'.tr),
                  onTap: () {},
                )
              ],
            ),
          );
        },
        backgroundColor: Colors.blue,
        child: Icon(
          Icons.add,
          color: Colors.white,
          size: Responsive.h(context, 30),
        ),
      ),
    );
  }

  Widget _buildCustomAppBar(bool isDarkMode) {
    return Container(
      padding: EdgeInsets.only(
        top: Responsive.h(context, 20),
        left: Responsive.w(context, 20),
        right: Responsive.w(context, 20),
        bottom: Responsive.h(context, 16),
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isDarkMode ? [TColors.darkerGrey, TColors.dark] : [TColors.primary, TColors.accent],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'tHomeAppName'.tr,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontSize: Responsive.font(context, 20),
              fontWeight: FontWeight.w600,
            ),
          ),
          Icon(Iconsax.scan, color: TColors.white, size: Responsive.w(context, 22)),
        ],
      ),
    );
  }
}