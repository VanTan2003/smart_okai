import 'package:flutter/material.dart';
import 'package:get/get.dart'; // Thêm import cho GetX
import '../../../../../utils/constanst/sizes.dart';
import '../../../../device_automation/screens/navigation_menu.dart';
import '../ellipsis/setting_device.dart';
import '../more_device/device_infomation.dart';
import '../more_device/history_of_operations.dart';
import '../more_device/time_for_turning_on_and_of.dart';
import 'custom_pill_switch.dart';
import 'helpfont.dart';

class DeviceCard extends StatelessWidget {
  final bool isOn;
  const DeviceCard({Key? key, this.isOn = false}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final formSize = Responsive.formContainerSize(context);

    return Container(
      width: formSize.width,
      padding: Responsive.formPadding(context),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(Responsive.r(context, 18)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: Responsive.r(context, 8),
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          /// Header
          Row(
            children: [
              IconButton(
                icon: Icon(Icons.more_vert, color: Colors.white, size: Responsive.w(context, 24)),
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
                          leading: const Icon(Icons.devices_outlined),
                          title: Text('tDevicemanagement'.tr),
                          onTap: () {
                            Navigator.pop(context);
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const CustomBottomNavigation()),
                            );
                          },
                        ),
                        ListTile(
                          leading: const Icon(Icons.edit_outlined),
                          title: Text('tDeviceCardRename'.tr), // Sử dụng key
                          onTap: () {
                            print('Đổi tên');
                            Navigator.pop(context);
                          },
                        ),
                        ListTile(
                          leading: const Icon(Icons.settings_outlined),
                          title: Text('tDeviceCardSettings'.tr), // Sử dụng key
                          onTap: () {
                            Navigator.pop(context);
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const SettingDevice()),
                            );
                          },
                        ),
                        ListTile(
                          leading: const Icon(Icons.share_outlined),
                          title: Text('tDeviceCardShare'.tr), // Sử dụng key
                          onTap: () {
                            print('Chia sẻ');
                            Navigator.pop(context);
                          },
                        ),
                        ListTile(
                          leading: Icon(Icons.delete_outline, color: Colors.red.shade700),
                          title: Text(
                            'tDeviceCardDelete'.tr, // Sử dụng key
                            style: TextStyle(color: Colors.red.shade700),
                          ),
                          onTap: () {
                            print('Xóa');
                            Navigator.pop(context);
                          },
                        ),
                      ],
                    ),
                  );
                },
              ),
              Expanded(
                child: Center(
                  child: Text(
                    'tDeviceCardExampleName'.tr, // Sử dụng key
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: Responsive.font(context, 16),
                    ),
                  ),
                ),
              ),
              IconButton(
                icon: Icon(Icons.settings_remote, color: Colors.white, size: Responsive.w(context, 24)),
                onPressed: () {
                  print('Settings pressed');
                },
              ),
            ],
          ),

          SizedBox(height: Responsive.h(context, TSizes.spaceBtwItems + 5)),

          /// Body
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(top: Responsive.h(context, 25)),
                child: Icon(Icons.memory, size: Responsive.w(context, 60), color: Colors.white.withOpacity(0.85)),
              ),
              SizedBox(width: Responsive.w(context, 20)),
              Expanded(
                child: Column(
                  children: [
                    Row(
                      children: [
                        Icon(Icons.power_settings_new, color: Colors.white, size: Responsive.w(context, 30)),
                        SizedBox(width: Responsive.w(context, 12)),
                        CustomPillSwitch(isOn: isOn),
                        SizedBox(width: Responsive.w(context, 8)),
                        Text(
                          isOn ? 'tDeviceCardStateOn'.tr : 'tDeviceCardStateOff'.tr,
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: Responsive.font(context, 14),
                          ),
                        ),
                        const Spacer(),
                        OutlinedButton(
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
                                    leading: const Icon(Icons.info),
                                    title: Text('tDeviceCardInfo'.tr),
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(builder: (context) => const DeviceInformation()),
                                      );
                                    },
                                  ),
                                  ListTile(
                                    leading: const Icon(Icons.schedule),
                                    title: Text('tDeviceCardSchedule'.tr),
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(builder: (context) => const TimeForTurningOnAndOf()),
                                      );
                                    },
                                  ),
                                  ListTile(
                                    leading: const Icon(Icons.history),
                                    title: Text('tDeviceCardHistory'.tr),
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(builder: (context) => const HistoryOfOperations()),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            );
                          },
                          style: OutlinedButton.styleFrom(
                            backgroundColor: const Color(0xFF009AC9),
                            foregroundColor: Colors.white,
                            padding: Responsive.buttonPadding(context),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Responsive.r(context, 12))),
                            side: BorderSide(color: Colors.white.withOpacity(0.4), width: 1.5),
                            elevation: 4,
                          ),
                          child: Text(
                            'tDeviceCardMore'.tr,
                            style: TextStyle(fontSize: Responsive.font(context, 14)),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: Responsive.h(context, TSizes.spaceBtwItems)),

                    /// Input + Run

                    Row(
                      children: [
                        Icon(Icons.settings_input_composite, color: Colors.white, size: Responsive.w(context, 30)),
                        SizedBox(width: Responsive.w(context, 12)),

                        // Flexible + minWidth = 0 để cho vùng select input có thể co nhỏ
                        Flexible(
                          child: Container(
                            constraints: const BoxConstraints(minWidth: 0),
                            child: GestureDetector(
                              onTap: () => print('Select input clicked'),
                              child: Container(
                                padding: Responsive.formPadding(context),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFE0E7FF),
                                  borderRadius: BorderRadius.circular(Responsive.r(context, 14)),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.08),
                                      blurRadius: Responsive.r(context, 4),
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        'tDeviceCardSelectInput'.tr,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          color: Colors.black87,
                                          fontWeight: FontWeight.w600,
                                          fontSize: Responsive.font(context, 14),
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: Responsive.w(context, 8)),
                                    Icon(Icons.arrow_forward_ios, size: Responsive.w(context, 16), color: Colors.black54),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),

                        SizedBox(width: Responsive.w(context, 12)),
                        OutlinedButton(
                          onPressed: () {
                          },
                          style: OutlinedButton.styleFrom(
                            backgroundColor: const Color(0xFF009AC9),
                            foregroundColor: Colors.white,
                            padding: Responsive.buttonPadding(context),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Responsive.r(context, 12))),
                            side: BorderSide(color: Colors.white.withOpacity(0.4), width: 1.5),
                            elevation: 4,
                          ),
                          child: Text(
                            'tDeviceCardRun'.tr,
                            style: TextStyle(fontSize: Responsive.font(context, 14.5)),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: Responsive.h(context, 18)),

          Text(
            'RF433-250724010042',
            style: TextStyle(
              color: Colors.white.withOpacity(0.9),
              fontSize: Responsive.font(context, 12),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}