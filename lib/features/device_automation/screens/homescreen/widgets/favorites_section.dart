import 'package:flutter/material.dart';

class FavoritesSection extends StatelessWidget {
  final List<Map<String, dynamic>> rooms = [
    {
      'name': 'Phòng khách',
      'icon': Icons.weekend_rounded,
      'gradient': [Color(0xFFFA709A), Color(0xFFFEE140)],
      'devices': 3,
    },
    {
      'name': 'Phòng ngủ',
      'icon': Icons.bed_rounded,
      'gradient': [Color(0xFF667EEA), Color(0xFF764BA2)],
      'devices': 5,
    },
    {
      'name': 'Nhà bếp',
      'icon': Icons.kitchen_rounded,
      'gradient': [Color(0xFF0BA360), Color(0xFF3CBA92)],
      'devices': 4,
    },
    {
      'name': 'Phòng tắm',
      'icon': Icons.bathtub_rounded,
      'gradient': [Color(0xFFF093FB), Color(0xFFF5576C)],
      'devices': 2,
    },
  ];

  FavoritesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GridView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 0.95,
          ),
          itemCount: rooms.length,
          itemBuilder: (context, index) {
            final room = rooms[index];
            return GestureDetector(
              onTap: () {},
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: room['gradient'],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: room['gradient'][0].withOpacity(0.3),
                      blurRadius: 20,
                      offset: Offset(0, 10),
                    ),
                  ],
                ),
                child: Stack(
                  children: [
                    Positioned(
                      right: -30,
                      bottom: -30,
                      child: Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 56,
                            height: 56,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.25),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Icon(room['icon'], color: Colors.white, size: 28),
                          ),
                          Spacer(),
                          Text(
                            room['name'],
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 6),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.25),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              '${room['devices']} thiết bị',
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
