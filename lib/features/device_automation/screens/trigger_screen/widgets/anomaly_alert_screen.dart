import 'package:flutter/material.dart';

import '../../../../../common/widgets/appbar/appbar.dart';

class AnomalyAlertScreen extends StatefulWidget {
  const AnomalyAlertScreen({Key? key}) : super(key: key);

  @override
  State<AnomalyAlertScreen> createState() => _AnomalyAlertScreenState();
}

class _AnomalyAlertScreenState extends State<AnomalyAlertScreen> {
  bool enabled = true;
  double sensitivity = 50;
  bool pushNotifications = true;
  bool emailNotifications = false;
  bool smsNotifications = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: TAppBar(
        showBackArrow: true,
        title: const Text(
          'Cảnh báo bất thường',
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
              gradient: LinearGradient(
                colors: [const Color(0xFFFF6B6B).withOpacity(0.1), const Color(0xFFFF8E53).withOpacity(0.1)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              border: Border.all(color: const Color(0xFFFF8E53).withOpacity(0.3)),
              borderRadius: BorderRadius.circular(16),
            ),
            padding: const EdgeInsets.all(16),
            child: const Text(
              'Phát hiện và cảnh báo các hoạt động bất thường của thiết bị trong nhà. Bảo vệ an ninh gia đình bạn 24/7.',
              style: TextStyle(fontSize: 14, color: Color(0xFF2D2D2D), fontWeight: FontWeight.w500),
            ),
          ),
          const SizedBox(height: 24),

          // Sensitivity Setting
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Độ nhạy cảm',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Color(0xFF2D2D2D)),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Thấp', style: TextStyle(fontSize: 14, color: Colors.grey.shade600)),
                    Text('Trung bình', style: TextStyle(fontSize: 14, color: Colors.grey.shade600)),
                    Text('Cao', style: TextStyle(fontSize: 14, color: Colors.grey.shade600)),
                  ],
                ),
                SliderTheme(
                  data: SliderThemeData(
                    activeTrackColor: const Color(0xFF5B5FFF),
                    inactiveTrackColor: const Color(0xFFE5E7EB),
                    thumbColor: const Color(0xFF5B5FFF),
                    trackHeight: 6,
                  ),
                  child: Slider(
                    value: sensitivity,
                    min: 0,
                    max: 100,
                    onChanged: (value) => setState(() => sensitivity = value),
                  ),
                ),
                Center(
                  child: Text(
                    'Độ nhạy hiện tại: ${sensitivity.round()}%',
                    style: TextStyle(fontSize: 14, color: Colors.grey.shade500, fontWeight: FontWeight.w500),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Notification Methods
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Phương thức thông báo',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Color(0xFF2D2D2D)),
                ),
                const SizedBox(height: 16),
                _buildNotificationTile(
                  icon: Icons.notifications,
                  gradient: [const Color(0xFF667EEA), const Color(0xFF764BA2)],
                  title: 'Thông báo đẩy',
                  subtitle: 'Nhận thông báo ngay trên điện thoại',
                  value: pushNotifications,
                  onChanged: (value) => setState(() => pushNotifications = value),
                ),
                const SizedBox(height: 16),
                _buildNotificationTile(
                  icon: Icons.email,
                  gradient: [const Color(0xFF00D2FC), const Color(0xFF3677FF)],
                  title: 'Email',
                  subtitle: 'Gửi chi tiết qua email',
                  value: emailNotifications,
                  onChanged: (value) => setState(() => emailNotifications = value),
                ),
                const SizedBox(height: 16),
                _buildNotificationTile(
                  icon: Icons.sms,
                  gradient: [const Color(0xFFFA709A), const Color(0xFFFED766)],
                  title: 'SMS',
                  subtitle: 'Tin nhắn văn bản khẩn cấp',
                  value: smsNotifications,
                  onChanged: (value) => setState(() => smsNotifications = value),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Recent Anomalies
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Hoạt động bất thường gần đây',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Color(0xFF2D2D2D)),
                ),
                const SizedBox(height: 16),
                _buildAnomalyItem(
                  device: 'Cảm biến cửa chính',
                  activity: 'Mở cửa lúc 2:30 AM',
                  time: '2 giờ trước',
                  severity: 'high',
                ),
                const SizedBox(height: 12),
                _buildAnomalyItem(
                  device: 'Đèn phòng khách',
                  activity: 'Bật/tắt 15 lần trong 5 phút',
                  time: '5 giờ trước',
                  severity: 'medium',
                ),
                const SizedBox(height: 12),
                _buildAnomalyItem(
                  device: 'Camera an ninh',
                  activity: 'Phát hiện chuyển động bất thường',
                  time: '1 ngày trước',
                  severity: 'high',
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Save Button
          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Đã lưu cài đặt'),
                  backgroundColor: Color(0xFF5B5FFF),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 20),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              elevation: 5,
              backgroundColor: const Color(0xFF5B5FFF),
              shadowColor: const Color(0xFF5B5FFF).withOpacity(0.4),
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

  Widget _buildNotificationTile({
    required IconData icon,
    required List<Color> gradient,
    required String title,
    required String subtitle,
    required bool value,
    required Function(bool) onChanged,
  }) {
    return Row(
      children: [
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: gradient),
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.all(10),
          child: Icon(icon, color: Colors.white, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF2D2D2D))),
              Text(subtitle, style: TextStyle(fontSize: 14, color: Colors.grey.shade500)),
            ],
          ),
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          activeColor: const Color(0xFF5B5FFF),
        ),
      ],
    );
  }

  Widget _buildAnomalyItem({
    required String device,
    required String activity,
    required String time,
    required String severity,
  }) {
    final isHigh = severity == 'high';
    return Container(
      decoration: BoxDecoration(
        color: isHigh ? const Color(0xFFFFEBEE) : const Color(0xFFFFF8E1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isHigh ? const Color(0xFFFF6B6B).withOpacity(0.2) : const Color(0xFFFF8E53).withOpacity(0.2),
        ),
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isHigh
                    ? [const Color(0xFFFF6B6B), const Color(0xFFFF8E53)]
                    : [const Color(0xFFFFA500), const Color(0xFFFF8E53)],
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.all(8),
            child: Icon(
              Icons.warning_rounded,
              color: Colors.white,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(device, style: const TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF2D2D2D))),
                const SizedBox(height: 4),
                Text(activity, style: TextStyle(fontSize: 14, color: Colors.grey.shade600)),
                const SizedBox(height: 8),
                Text(time, style: TextStyle(fontSize: 12, color: Colors.grey.shade400)),
              ],
            ),
          ),
          TextButton(
            onPressed: () {},
            child: const Text('Chi tiết', style: TextStyle(color: Color(0xFF5B5FFF), fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }
}