import 'package:flutter/material.dart';

class AIFeaturesSection extends StatelessWidget {
  final List<Map<String, dynamic>> features = [
    {
      'icon': Icons.mic_rounded,
      'label': 'Live\nRecording',
      'gradient': [Color(0xFFFA709A), Color(0xFFFEE140)],
    },
    {
      'icon': Icons.g_translate_rounded,
      'label': 'Simultaneous\nInterpretation',
      'gradient': [Color(0xFF667EEA), Color(0xFF764BA2)],
    },
    {
      'icon': Icons.chat_bubble_rounded,
      'label': 'Conversation\nMode',
      'gradient': [Color(0xFFF093FB), Color(0xFFF5576C)],
    },
  ];

  AIFeaturesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'AI Note and Translate',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A1A2E),
                  letterSpacing: -0.5,
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.arrow_forward_ios_rounded, size: 16, color: Color(0xFF667EEA)),
              ),
            ],
          ),
        ),
        SizedBox(height: 12),
        Row(
          children: features.asMap().entries.map((entry) {
            final index = entry.key;
            final feature = entry.value;
            return Expanded(
              child: Padding(
                padding: EdgeInsets.only(right: index < features.length - 1 ? 12 : 0),
                child: GestureDetector(
                  onTap: () {},
                  child: Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Color(0xFFE5E7EB), width: 1.5),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 10,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Container(
                          width: 54,
                          height: 54,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(colors: feature['gradient']),
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: feature['gradient'][0].withOpacity(0.3),
                                blurRadius: 12,
                                offset: Offset(0, 6),
                              ),
                            ],
                          ),
                          child: Icon(feature['icon'], color: Colors.white, size: 26),
                        ),
                        SizedBox(height: 12),
                        Text(
                          feature['label'],
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 11,
                            height: 1.3,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF374151),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}