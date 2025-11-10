import 'package:flutter/material.dart';

import '../../../../../common/widgets/appbar/appbar.dart';

class WeatherAlertScreen extends StatefulWidget {
  const WeatherAlertScreen({Key? key}) : super(key: key);

  @override
  State<WeatherAlertScreen> createState() => _WeatherAlertScreenState();
}

class _WeatherAlertScreenState extends State<WeatherAlertScreen> {
  bool enabled = true;
  bool heavyRainAlert = true;
  bool stormAlert = true;
  bool snowAlert = true;
  bool windAlert = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: TAppBar(
        showBackArrow: true,
        title: const Text(
          'Cảnh báo thiên tai',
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
              color: Colors.indigo.shade50,
              border: Border.all(color: Colors.indigo.shade200),
              borderRadius: BorderRadius.circular(16),
            ),
            padding: const EdgeInsets.all(16),
            child: Text(
              'Cảnh báo thời tiết xấu 24/24. Nhận thông báo về mưa lớn, bão, tuyết và các hiện tượng thời tiết nguy hiểm.',
              style: TextStyle(fontSize: 14, color: Colors.indigo.shade900),
            ),
          ),
          const SizedBox(height: 24),

          // Current Weather
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue.shade400, Colors.indigo.shade600],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: Colors.blue.withOpacity(0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Thời tiết hiện tại',
                          style: TextStyle(color: Colors.white70, fontSize: 14),
                        ),
                        SizedBox(height: 8),
                        Text(
                          '26°C',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 40,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Mây nhiều',
                          style: TextStyle(color: Colors.white, fontSize: 18),
                        ),
                      ],
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      padding: const EdgeInsets.all(16),
                      child: const Icon(Icons.cloud, color: Colors.white, size: 48),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Container(
                  decoration: BoxDecoration(
                    border: Border(
                      top: BorderSide(color: Colors.white.withOpacity(0.2)),
                    ),
                  ),
                  padding: const EdgeInsets.only(top: 16),
                  child: const Row(
                    children: [
                      Expanded(
                        child: Column(
                          children: [
                            Text('Độ ẩm', style: TextStyle(color: Colors.white70, fontSize: 12)),
                            SizedBox(height: 4),
                            Text('75%', style: TextStyle(color: Colors.white, fontSize: 18)),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          children: [
                            Text('Tốc độ gió', style: TextStyle(color: Colors.white70, fontSize: 12)),
                            SizedBox(height: 4),
                            Text('15 km/h', style: TextStyle(color: Colors.white, fontSize: 18)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Alert Types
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
                  'Loại cảnh báo',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 16),
                _buildAlertTypeTile(
                  icon: Icons.grain,
                  color: Colors.blue,
                  title: 'Mưa lớn',
                  subtitle: 'Cảnh báo mưa to, mưa rất to',
                  value: heavyRainAlert,
                  onChanged: (value) => setState(() => heavyRainAlert = value),
                ),
                const SizedBox(height: 16),
                _buildAlertTypeTile(
                  icon: Icons.storm,
                  color: Colors.purple,
                  title: 'Bão',
                  subtitle: 'Cảnh báo bão, áp thấp nhiệt đới',
                  value: stormAlert,
                  onChanged: (value) => setState(() => stormAlert = value),
                ),
                const SizedBox(height: 16),
                _buildAlertTypeTile(
                  icon: Icons.ac_unit,
                  color: Colors.cyan,
                  title: 'Tuyết',
                  subtitle: 'Cảnh báo tuyết rơi, băng giá',
                  value: snowAlert,
                  onChanged: (value) => setState(() => snowAlert = value),
                ),
                const SizedBox(height: 16),
                _buildAlertTypeTile(
                  icon: Icons.air,
                  color: Colors.grey,
                  title: 'Gió mạnh',
                  subtitle: 'Cảnh báo gió giật mạnh',
                  value: windAlert,
                  onChanged: (value) => setState(() => windAlert = value),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Recent Alerts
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
                  'Cảnh báo gần đây',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 16),
                _buildAlertItem(
                  icon: Icons.air,
                  color: Colors.purple,
                  title: 'Cảnh báo bão cấp 3',
                  description: 'Dự báo bão mạnh trong 24 giờ tới',
                  time: '2 giờ trước',
                  severity: 'high',
                ),
                const SizedBox(height: 12),
                _buildAlertItem(
                  icon: Icons.grain,
                  color: Colors.blue,
                  title: 'Mưa lớn',
                  description: 'Mưa to đến rất to từ 18:00 hôm nay',
                  time: '5 giờ trước',
                  severity: 'medium',
                ),
                const SizedBox(height: 12),
                _buildAlertItem(
                  icon: Icons.air,
                  color: Colors.grey,
                  title: 'Gió mạnh',
                  description: 'Gió giật cấp 6-7 vùng ven biển',
                  time: '1 ngày trước',
                  severity: 'medium',
                ),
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
              backgroundColor: MaterialStateProperty.all(Colors.indigo.shade500),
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

  Widget _buildAlertTypeTile({
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
    required bool value,
    required Function(bool) onChanged,
  }) {
    return Row(
      children: [
        Container(
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.all(8),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
              Text(subtitle, style: TextStyle(fontSize: 14, color: Colors.grey.shade500)),
            ],
          ),
        ),
        Switch(
          value: value,
          onChanged: onChanged,
        ),
      ],
    );
  }

  Widget _buildAlertItem({
    required IconData icon,
    required Color color,
    required String title,
    required String description,
    required String time,
    required String severity,
  }) {
    final isHigh = severity == 'high';
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              color: isHigh ? Colors.red.shade100 : Colors.yellow.shade100,
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.all(8),
            child: Icon(
              icon,
              color: isHigh ? Colors.red.shade600 : Colors.yellow.shade600,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                    if (isHigh)
                      Icon(Icons.warning, size: 16, color: Colors.red.shade500),
                  ],
                ),
                const SizedBox(height: 4),
                Text(description, style: TextStyle(fontSize: 14, color: Colors.grey.shade600)),
                const SizedBox(height: 8),
                Text(time, style: TextStyle(fontSize: 12, color: Colors.grey.shade400)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
