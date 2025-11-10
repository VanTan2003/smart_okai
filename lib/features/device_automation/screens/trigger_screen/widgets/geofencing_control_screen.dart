import 'package:flutter/material.dart';

import '../../../../../common/widgets/appbar/appbar.dart';

class GeofencingControlScreen extends StatefulWidget {
  const GeofencingControlScreen({Key? key}) : super(key: key);

  @override
  State<GeofencingControlScreen> createState() => _GeofencingControlScreenState();
}

class _GeofencingControlScreenState extends State<GeofencingControlScreen> {
  bool enabled = true;
  int radius = 200;
  String currentStatus = 'home'; // 'home' or 'away'

  List<GeofenceAction> leaveHomeActions = [
    GeofenceAction(id: '1', action: 'Khóa cửa chính', device: 'Khóa thông minh', icon: Icons.lock, enabled: true),
    GeofenceAction(id: '2', action: 'Tắt tất cả đèn', device: 'Hệ thống đèn', icon: Icons.lightbulb_outline, enabled: true),
    GeofenceAction(id: '3', action: 'Tắt điều hòa', device: 'Điều hòa', icon: Icons.ac_unit, enabled: true),
    GeofenceAction(id: '4', action: 'Bật camera an ninh', device: 'Camera', icon: Icons.videocam, enabled: true),
  ];

  List<GeofenceAction> arriveHomeActions = [
    GeofenceAction(id: '1', action: 'Mở khóa cửa chính', device: 'Khóa thông minh', icon: Icons.lock_open, enabled: true),
    GeofenceAction(id: '2', action: 'Bật đèn hành lang', device: 'Đèn hành lang', icon: Icons.lightbulb_outline, enabled: true),
    GeofenceAction(id: '3', action: 'Bật điều hòa 24°C', device: 'Điều hòa', icon: Icons.ac_unit, enabled: false),
  ];

  void _toggleLeaveAction(String id) {
    setState(() {
      final index = leaveHomeActions.indexWhere((a) => a.id == id);
      if (index != -1) {
        leaveHomeActions[index].enabled = !leaveHomeActions[index].enabled;
      }
    });
  }

  void _toggleArriveAction(String id) {
    setState(() {
      final index = arriveHomeActions.indexWhere((a) => a.id == id);
      if (index != -1) {
        arriveHomeActions[index].enabled = !arriveHomeActions[index].enabled;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: TAppBar(
        showBackArrow: true,
        title: const Text(
          'Cảm biến vị trí',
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
              color: Colors.pink.shade50,
              border: Border.all(color: Colors.pink.shade200),
              borderRadius: BorderRadius.circular(16),
            ),
            padding: const EdgeInsets.all(16),
            child: Text(
              'Kích hoạt tự động khi bạn rời khỏi hoặc về đến nhà. Tiết kiệm năng lượng và tăng cường an ninh.',
              style: TextStyle(fontSize: 14, color: Colors.pink.shade900),
            ),
          ),
          const SizedBox(height: 24),

          // Current Status
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.pink.shade500, Colors.purple.shade600],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: Colors.pink.withOpacity(0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            padding: const EdgeInsets.all(24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Trạng thái hiện tại',
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      currentStatus == 'home' ? 'Đang ở nhà' : 'Đã rời nhà',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Cập nhật: 5 phút trước',
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                  ],
                ),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  padding: const EdgeInsets.all(16),
                  child: Icon(
                    currentStatus == 'home' ? Icons.home : Icons.location_on,
                    color: Colors.white,
                    size: 48,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Geofence Radius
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
              children: [
                const Text(
                  'Bán kính phát hiện',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 16),
                Text(
                  '${radius}m',
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.w600,
                    color: Colors.pink.shade600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Khoảng cách từ nhà',
                  style: TextStyle(fontSize: 14, color: Colors.grey.shade500),
                ),
                const SizedBox(height: 16),
                Slider(
                  value: radius.toDouble(),
                  min: 50,
                  max: 500,
                  divisions: 9,
                  onChanged: (value) => setState(() => radius = value.round()),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('50m', style: TextStyle(fontSize: 14, color: Colors.grey.shade500)),
                    Text('500m', style: TextStyle(fontSize: 14, color: Colors.grey.shade500)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Leave Home Actions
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
                  'Khi rời khỏi nhà',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 16),
                ...leaveHomeActions.map((action) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.grey.shade50,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: action.enabled ? Colors.red.shade500 : Colors.grey.shade300,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            padding: const EdgeInsets.all(8),
                            child: Icon(action.icon, color: Colors.white, size: 20),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  action.action,
                                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                                ),
                                Text(
                                  action.device,
                                  style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
                                ),
                              ],
                            ),
                          ),
                          Switch(
                            value: action.enabled,
                            onChanged: (value) => _toggleLeaveAction(action.id),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Arrive Home Actions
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
                  'Khi về đến nhà',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 16),
                ...arriveHomeActions.map((action) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.grey.shade50,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: action.enabled ? Colors.green.shade500 : Colors.grey.shade300,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            padding: const EdgeInsets.all(8),
                            child: Icon(action.icon, color: Colors.white, size: 20),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  action.action,
                                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                                ),
                                Text(
                                  action.device,
                                  style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
                                ),
                              ],
                            ),
                          ),
                          Switch(
                            value: action.enabled,
                            onChanged: (value) => _toggleArriveAction(action.id),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Save Button
          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Đã lưu cài đặt')),
              );
            },
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 20),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              elevation: 5,
            ).copyWith(
              backgroundColor: MaterialStateProperty.all(Colors.pink.shade500),
            ),
            child: const Text(
              'Lưu cài đặt',
              style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}

class GeofenceAction {
  final String id;
  final String action;
  final String device;
  final IconData icon;
  bool enabled;

  GeofenceAction({
    required this.id,
    required this.action,
    required this.device,
    required this.icon,
    required this.enabled,
  });
}
