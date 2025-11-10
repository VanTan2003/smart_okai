import 'package:flutter/material.dart';

import '../../../../../common/widgets/appbar/appbar.dart';

class ScheduleControlScreen extends StatefulWidget {
  const ScheduleControlScreen({Key? key}) : super(key: key);

  @override
  State<ScheduleControlScreen> createState() => _ScheduleControlScreenState();
}

class _ScheduleControlScreenState extends State<ScheduleControlScreen> {
  List<ScheduleItem> schedules = [
    ScheduleItem(
      id: '1',
      name: 'Bật đèn buổi sáng',
      time: '07:00',
      days: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri'],
      action: 'Bật',
      device: 'Đèn phòng ngủ',
      enabled: true,
    ),
    ScheduleItem(
      id: '2',
      name: 'Tắt điều hòa ban đêm',
      time: '23:00',
      days: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'],
      action: 'Tắt',
      device: 'Điều hòa phòng ngủ',
      enabled: true,
    ),
    ScheduleItem(
      id: '3',
      name: 'Bật camera an ninh',
      time: '18:00',
      days: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri'],
      action: 'Bật',
      device: 'Camera ngoài trời',
      enabled: false,
    ),
  ];

  bool showAddForm = false;

  void _toggleSchedule(String id) {
    setState(() {
      final index = schedules.indexWhere((s) => s.id == id);
      if (index != -1) {
        schedules[index].enabled = !schedules[index].enabled;
      }
    });
  }

  void _deleteSchedule(String id) {
    setState(() {
      schedules.removeWhere((s) => s.id == id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final daysOfWeek = [
      {'short': 'Mon', 'full': 'T2'},
      {'short': 'Tue', 'full': 'T3'},
      {'short': 'Wed', 'full': 'T4'},
      {'short': 'Thu', 'full': 'T5'},
      {'short': 'Fri', 'full': 'T6'},
      {'short': 'Sat', 'full': 'T7'},
      {'short': 'Sun', 'full': 'CN'},
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: TAppBar(
        showBackArrow: true,
        title: const Text(
          'Lịch trình tự động',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            letterSpacing: -0.5,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Description
          Container(
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              border: Border.all(color: Colors.blue.shade200),
              borderRadius: BorderRadius.circular(16),
            ),
            padding: const EdgeInsets.all(16),
            child: Text(
              'Đặt lịch hoạt động theo giờ cho các thiết bị. Tự động hóa hoàn toàn cuộc sống hàng ngày của bạn.',
              style: TextStyle(fontSize: 14, color: Colors.blue.shade900),
            ),
          ),
          const SizedBox(height: 24),

          // Schedules List
          ...schedules.map((schedule) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: schedule.enabled ? Colors.blue.shade500 : Colors.grey.shade300,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          padding: const EdgeInsets.all(8),
                          child: const Icon(Icons.access_time, color: Colors.white, size: 20),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                schedule.name,
                                style: const TextStyle(fontWeight: FontWeight.w600),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                schedule.time,
                                style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w600),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${schedule.action} ${schedule.device}',
                                style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                              ),
                            ],
                          ),
                        ),
                        Switch(
                          value: schedule.enabled,
                          onChanged: (value) => _toggleSchedule(schedule.id),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Days Selection
                    Row(
                      children: daysOfWeek.map((day) {
                        final isSelected = schedule.days.contains(day['short']);
                        return Expanded(
                          child: Container(
                            margin: const EdgeInsets.symmetric(horizontal: 2),
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            decoration: BoxDecoration(
                              color: isSelected ? Colors.blue.shade500 : Colors.grey.shade100,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              day['full']!,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 12,
                                color: isSelected ? Colors.white : Colors.grey.shade400,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 12),

                    Row(
                      children: [
                        Expanded(
                          child: TextButton(
                            onPressed: () {},
                            child: const Text('Chỉnh sửa'),
                          ),
                        ),
                        Expanded(
                          child: TextButton(
                            onPressed: () => _deleteSchedule(schedule.id),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.delete, size: 16, color: Colors.red),
                                SizedBox(width: 4),
                                Text('Xóa', style: TextStyle(color: Colors.red)),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }),
          const SizedBox(height: 8),

          // Add Schedule Form
          if (showAddForm)
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Tạo lịch trình mới',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    decoration: InputDecoration(
                      labelText: 'Tên lịch trình',
                      hintText: 'Nhập tên',
                      filled: true,
                      fillColor: Colors.grey.shade50,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.grey.shade200),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    decoration: InputDecoration(
                      labelText: 'Thời gian',
                      filled: true,
                      fillColor: Colors.grey.shade50,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.grey.shade200),
                      ),
                    ),
                    readOnly: true,
                    onTap: () async {
                      await showTimePicker(
                        context: context,
                        initialTime: TimeOfDay.now(),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      labelText: 'Thiết bị',
                      filled: true,
                      fillColor: Colors.grey.shade50,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.grey.shade200),
                      ),
                    ),
                    hint: const Text('Chọn thiết bị'),
                    items: const [
                      DropdownMenuItem(value: 'light_bedroom', child: Text('Đèn phòng ngủ')),
                      DropdownMenuItem(value: 'light_living', child: Text('Đèn phòng khách')),
                      DropdownMenuItem(value: 'ac', child: Text('Điều hòa')),
                      DropdownMenuItem(value: 'camera', child: Text('Camera')),
                    ],
                    onChanged: (value) {},
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      labelText: 'Hành động',
                      filled: true,
                      fillColor: Colors.grey.shade50,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.grey.shade200),
                      ),
                    ),
                    hint: const Text('Chọn hành động'),
                    items: const [
                      DropdownMenuItem(value: 'on', child: Text('Bật')),
                      DropdownMenuItem(value: 'off', child: Text('Tắt')),
                    ],
                    onChanged: (value) {},
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => setState(() => showAddForm = false),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            backgroundColor: Colors.grey.shade200,
                            foregroundColor: Colors.grey.shade700,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text('Hủy'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            setState(() => showAddForm = false);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Đã lưu lịch trình')),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            backgroundColor: Colors.blue.shade500,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text('Lưu', style: TextStyle(color: Colors.white)),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

          // Add Button
          if (!showAddForm)
            ElevatedButton(
              onPressed: () => setState(() => showAddForm = true),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 20),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                elevation: 5,
              ).copyWith(
                backgroundColor: MaterialStateProperty.all(Colors.blue.shade500),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add, color: Colors.white),
                  SizedBox(width: 8),
                  Text(
                    'Thêm lịch trình mới',
                    style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class ScheduleItem {
  final String id;
  final String name;
  final String time;
  final List<String> days;
  final String action;
  final String device;
  bool enabled;

  ScheduleItem({
    required this.id,
    required this.name,
    required this.time,
    required this.days,
    required this.action,
    required this.device,
    required this.enabled,
  });
}
