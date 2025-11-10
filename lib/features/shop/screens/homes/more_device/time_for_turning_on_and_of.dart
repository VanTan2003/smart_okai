import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../common/widgets/appbar/appbar.dart';
import '../../../../../utils/constanst/colors.dart';
import '../../../../../utils/constanst/sizes.dart';

enum CountdownAction { turnOn, turnOff }

class TimeForTurningOnAndOf extends StatefulWidget {
  const TimeForTurningOnAndOf({super.key});

  @override
  State<TimeForTurningOnAndOf> createState() => _TimeForTurningOnAndOfState();
}

class _TimeForTurningOnAndOfState extends State<TimeForTurningOnAndOf> {

  final List<Map<String, dynamic>> schedules = [
    {"time": "07:00", "action": "tScheduleOn", "days": "tScheduleEveryday", "enabled": true},
    {"time": "23:00", "action": "tScheduleOff", "days": "tScheduleWeekdays", "enabled": false},
  ];

  Timer? _onTimer;
  Duration? _onRemainingTime;
  Timer? _offTimer;
  Duration? _offRemainingTime;

  @override
  void dispose() {
    _onTimer?.cancel();
    _offTimer?.cancel();
    super.dispose();
  }

  void _startCountdown(Duration duration, CountdownAction action) {
    if (action == CountdownAction.turnOn) {
      _onTimer?.cancel();
      setState(() => _onRemainingTime = duration);
      _onTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
        if (_onRemainingTime!.inSeconds <= 0) {
          timer.cancel();
          Get.snackbar("Thông báo", "Đã BẬT thiết bị theo lịch đếm ngược.");
          setState(() { _onTimer = null; _onRemainingTime = null; });
        } else {
          setState(() => _onRemainingTime = _onRemainingTime! - const Duration(seconds: 1));
        }
      });
    } else {
      _offTimer?.cancel();
      setState(() => _offRemainingTime = duration);
      _offTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
        if (_offRemainingTime!.inSeconds <= 0) {
          timer.cancel();
          Get.snackbar("Thông báo", "Đã TẮT thiết bị theo lịch đếm ngược.");
          setState(() { _offTimer = null; _offRemainingTime = null; });
        } else {
          setState(() => _offRemainingTime = _offRemainingTime! - const Duration(seconds: 1));
        }
      });
    }
  }

  void _cancelCountdown(CountdownAction action) {
    if (action == CountdownAction.turnOn) {
      _onTimer?.cancel();
      setState(() { _onTimer = null; _onRemainingTime = null; });
    } else {
      _offTimer?.cancel();
      setState(() { _offTimer = null; _offRemainingTime = null; });
    }
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final hours = twoDigits(duration.inHours);
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return duration.inHours > 0 ? "$hours:$minutes:$seconds" : "$minutes:$seconds";
  }

  void _showCustomDurationPicker(CountdownAction selectedAction) {
    Duration duration = const Duration(minutes: 10);
    showCupertinoModalPopup(
      context: context,
      builder: (BuildContext context) {
        return Container(
          height: 280,
          color: CupertinoColors.systemBackground.resolveFrom(context),
          child: SafeArea(
            top: false,
            child: Column(
              children: [
                Expanded(
                  child: CupertinoTimerPicker(
                    mode: CupertinoTimerPickerMode.hm,
                    initialTimerDuration: duration,
                    onTimerDurationChanged: (Duration newDuration) {
                      duration = newDuration;
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 100, vertical: 16),
                  child: ElevatedButton(
                    child: Text('tDone'.tr),
                    onPressed: () {
                      Navigator.pop(context);
                      if (duration.inSeconds > 0) {
                        _startCountdown(duration, selectedAction);
                      }
                    },
                  ),
                ),
                SizedBox(height: 10,)
              ],
            ),
          ),
        );
      },
    );
  }

  void _showCountdownPicker() {
    CountdownAction selectedAction = CountdownAction.turnOff;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            final isTimerRunningForSelectedAction =
                (selectedAction == CountdownAction.turnOn && _onTimer != null) ||
                    (selectedAction == CountdownAction.turnOff && _offTimer != null);

            return Padding(
              padding: const EdgeInsets.all(TSizes.defaultSpace),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('tCountdownTitle'.tr, style: Theme.of(context).textTheme.headlineSmall),
                  const SizedBox(height: TSizes.spaceBtwItems),

                  ToggleButtons(
                    isSelected: [
                      selectedAction == CountdownAction.turnOn,
                      selectedAction == CountdownAction.turnOff,
                    ],
                    onPressed: (index) {
                      setSheetState(() {
                        selectedAction = index == 0 ? CountdownAction.turnOn : CountdownAction.turnOff;
                      });
                    },
                    borderRadius: BorderRadius.circular(TSizes.borderRadiusMd),
                    selectedColor: TColors.white,
                    fillColor: TColors.primary,
                    children: [
                      Padding(padding: const EdgeInsets.symmetric(horizontal: TSizes.lg), child: Text('tScheduleOn'.tr)),
                      Padding(padding: const EdgeInsets.symmetric(horizontal: TSizes.lg), child: Text('tScheduleOff'.tr)),
                    ],
                  ),
                  const SizedBox(height: TSizes.spaceBtwSections),

                  ListTile(
                    enabled: !isTimerRunningForSelectedAction,
                    leading: Icon(Iconsax.timer_1, color: isTimerRunningForSelectedAction ? Colors.grey : TColors.primary),
                    title: Text('tCountdownMinutes'.trParams({'minutes': '15'})),
                    onTap: isTimerRunningForSelectedAction ? null : () {
                      _startCountdown(const Duration(minutes: 15), selectedAction);
                      Navigator.pop(context);
                    },
                  ),
                  ListTile(
                    enabled: !isTimerRunningForSelectedAction,
                    leading: Icon(Iconsax.timer_1, color: isTimerRunningForSelectedAction ? Colors.grey : TColors.primary),
                    title: Text('tCountdownMinutes'.trParams({'minutes': '30'})),
                    onTap: isTimerRunningForSelectedAction ? null : () {
                      _startCountdown(const Duration(minutes: 30), selectedAction);
                      Navigator.pop(context);
                    },
                  ),
                  const Divider(),
                  ListTile(
                    enabled: !isTimerRunningForSelectedAction,
                    leading: Icon(Iconsax.setting_4, color: isTimerRunningForSelectedAction ? Colors.grey : TColors.primary),
                    title: Text('tCountdownCustom'.tr),
                    onTap: isTimerRunningForSelectedAction ? null : () {
                      Navigator.pop(context);
                      _showCustomDurationPicker(selectedAction);
                    },
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _showAddScheduleDialog() {
    TimeOfDay selectedTime = TimeOfDay.now();
    String action = "tScheduleOn";
    String repeat = "tScheduleEveryday";
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text('tScheduleAddTitle'.tr),
          content: StatefulBuilder(
            builder: (context, setStateDialog) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Iconsax.clock, color: TColors.primary),
                    title: TextButton(
                      onPressed: () async {
                        final picked = await showTimePicker(context: context, initialTime: selectedTime);
                        if (picked != null) setStateDialog(() => selectedTime = picked);
                      },
                      child: Text(
                        selectedTime.format(context),
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(color: TColors.primary),
                      ),
                    ),
                  ),
                  const SizedBox(height: TSizes.spaceBtwItems),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.power_settings_new, color: TColors.primary),
                    title: DropdownButton<String>(
                      value: action,
                      isExpanded: true,
                      items: ["tScheduleOn", "tScheduleOff"]
                          .map((e) => DropdownMenuItem(value: e, child: Text(e.tr)))
                          .toList(),
                      onChanged: (val) => setStateDialog(() => action = val!),
                    ),
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Iconsax.repeat, color: TColors.primary),
                    title: DropdownButton<String>(
                      value: repeat,
                      isExpanded: true,
                      items: ["tScheduleEveryday", "tScheduleOnce", "tScheduleWeekdays"]
                          .map((e) => DropdownMenuItem(value: e, child: Text(e.tr)))
                          .toList(),
                      onChanged: (val) => setStateDialog(() => repeat = val!),
                    ),
                  ),
                ],
              );
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text('tScheduleCancel'.tr),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  schedules.add({
                    "time": selectedTime.format(context),
                    "action": action,
                    "days": repeat,
                    "enabled": true,
                  });
                });
                Navigator.of(dialogContext).pop();
              },
              child: Text('tScheduleSave'.tr),
            ),
          ],
        );
      },
    );
  }

  Widget _buildCountdownStatusWidgets() {
    return Column(
      children: [
        if (_onTimer != null && _onRemainingTime != null)
          Card(
            color: TColors.success.withOpacity(0.1),
            margin: const EdgeInsets.only(bottom: TSizes.spaceBtwItems),
            child: ListTile(
              leading: const Icon(Iconsax.timer_pause, color: TColors.success),
              title: Text('tCountdownActionIn'.trParams({'action': 'tScheduleOn'.tr.toLowerCase()}), style: Theme.of(context).textTheme.titleMedium),
              subtitle: Text(
                _formatDuration(_onRemainingTime!),
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: TColors.success),
              ),
              trailing: TextButton(
                onPressed: () => _cancelCountdown(CountdownAction.turnOn),
                child: Text('tCountdownCancel'.tr),
              ),
            ),
          ),

        if (_offTimer != null && _offRemainingTime != null)
          Card(
            color: TColors.primary.withOpacity(0.1),
            margin: const EdgeInsets.only(bottom: TSizes.spaceBtwItems),
            child: ListTile(
              leading: const Icon(Iconsax.timer_pause, color: TColors.primary),
              title: Text('tCountdownActionIn'.trParams({'action': 'tScheduleOff'.tr.toLowerCase()}), style: Theme.of(context).textTheme.titleMedium),
              subtitle: Text(
                _formatDuration(_offRemainingTime!),
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: TColors.primary),
              ),
              trailing: TextButton(
                onPressed: () => _cancelCountdown(CountdownAction.turnOff),
                child: Text('tCountdownCancel'.tr),
              ),
            ),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TAppBar(
        showBackArrow: true,
        title: Text('tScheduleTitle'.tr),
        acctions: [
          IconButton(onPressed: _showCountdownPicker, icon: const Icon(Iconsax.timer_1)),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(TSizes.defaultSpace),
        child: Column(
          children: [
            _buildCountdownStatusWidgets(),

            Expanded(
              child: ListView.builder(
                itemCount: schedules.length,
                itemBuilder: (context, index) {
                  final item = schedules[index];
                  return Card(
                    elevation: TSizes.cardElevation,
                    margin: const EdgeInsets.only(bottom: TSizes.spaceBtwItems),
                    child: ListTile(
                      leading: const Icon(Iconsax.clock, color: TColors.primary),
                      title: Text(
                        'tScheduleAutoAction'.trParams({'action': (item['action'] as String).tr.toLowerCase()}),
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      subtitle: Text(
                        "${item['time']} - ${(item['days'] as String).tr}",
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                      trailing: Switch(
                        value: item['enabled'],
                        onChanged: (val) => setState(() => item['enabled'] = val),
                      ),
                      onLongPress: () {
                        showDialog(
                          context: context,
                          builder: (dialogContext) {
                            return AlertDialog(
                              title: Text('tScheduleDeleteTitle'.tr),
                              content: Text('tScheduleDeleteConfirm'.tr),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.of(dialogContext).pop(),
                                  child: Text('tScheduleCancel'.tr),
                                ),
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(backgroundColor: TColors.error),
                                  onPressed: () {
                                    setState(() => schedules.removeAt(index));
                                    Navigator.of(dialogContext).pop();
                                  },
                                  child: Text('tScheduleDelete'.tr),
                                ),
                              ],
                            );
                          },
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddScheduleDialog,
        backgroundColor: TColors.primary,
        child: const Icon(Iconsax.add, color: TColors.white),
      ),
    );
  }
}