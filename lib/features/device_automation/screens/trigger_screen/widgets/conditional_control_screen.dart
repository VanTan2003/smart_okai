import 'package:flutter/material.dart';

import '../../../../../common/widgets/appbar/appbar.dart';

class ConditionalControlScreen extends StatefulWidget {
  const ConditionalControlScreen({Key? key}) : super(key: key);

  @override
  State<ConditionalControlScreen> createState() => _ConditionalControlScreenState();
}

class _ConditionalControlScreenState extends State<ConditionalControlScreen> {
  bool enabled = true;

  final List<String> sampleDevices = [
    'Cảm biến cửa phòng ngủ',
    'Cảm biến cửa phòng khách',
    'Cảm biến chuyển động hành lang',
    'Cảm biến nhiệt độ',
    'Cảm biến ánh sáng',
    'Đèn trần phòng ngủ',
    'Đèn trần phòng khách',
    'Đèn hành lang',
    'Đèn sân',
    'Quạt trần',
    'Điều hòa',
    'Rèm cửa',
    'Ổ cắm thông minh',
    'Loa thông minh',
  ];

  List<ConditionItem> conditions = [
    ConditionItem(
      id: '1',
      device: 'Cảm biến cửa phòng ngủ',
      state: 'open',
      operator: 'AND',
    ),
    ConditionItem(
      id: '2',
      device: 'Cảm biến ánh sáng',
      state: 'dark',
      operator: 'AND',
    ),
  ];

  List<ActionItem> actions = [
    ActionItem(
      id: '1',
      device: 'Đèn trần phòng khách',
      action: 'on',
    ),
    ActionItem(
      id: '2',
      device: 'Đèn hành lang',
      action: 'on',
    ),
  ];

  void _addCondition() {
    setState(() {
      conditions.add(ConditionItem(
        id: DateTime.now().toString(),
        device: '',
        state: '',
        operator: 'AND',
      ));
    });
  }

  void _removeCondition(String id) {
    setState(() {
      conditions.removeWhere((c) => c.id == id);
    });
  }

  void _addAction() {
    setState(() {
      actions.add(ActionItem(
        id: DateTime.now().toString(),
        device: '',
        action: '',
      ));
    });
  }

  void _removeAction(String id) {
    setState(() {
      actions.removeWhere((a) => a.id == id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: TAppBar(
        showBackArrow: true,
        title: const Text(
          'Điều khiển theo điều kiện',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            letterSpacing: -0.5,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF10B981), Color(0xFF059669)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF10B981).withOpacity(0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            padding: const EdgeInsets.all(20),
            child: const Row(
              children: [
                Icon(Icons.auto_awesome, color: Colors.white, size: 24),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Tự động hóa các thiết bị dựa trên điều kiện được đặt trước. Kết hợp nhiều thiết bị cùng hoạt động.',
                    style: TextStyle(fontSize: 14, color: Colors.white, fontWeight: FontWeight.w500, height: 1.5),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Conditions Section
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.grey.shade200, width: 1),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 20,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.rule, color: Color(0xFF3B82F6), size: 22),
                        SizedBox(width: 8),
                        Text(
                          'Điều kiện (NẾU)',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Color(0xFF1F2937)),
                        ),
                      ],
                    ),
                    Container(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF3B82F6), Color(0xFF2563EB)],
                        ),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF3B82F6).withOpacity(0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: TextButton.icon(
                        onPressed: _addCondition,
                        icon: const Icon(Icons.add_circle, size: 18, color: Colors.white),
                        label: const Text(
                          'Thêm',
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                        ),
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                ...conditions.asMap().entries.map((entry) {
                  final index = entry.key;
                  final condition = entry.value;
                  return Column(
                    children: [
                      if (index > 0) ...[
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [Color(0xFFFBBF24), Color(0xFFF59E0B)],
                                ),
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFFF59E0B).withOpacity(0.3),
                                    blurRadius: 8,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: const Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.link, color: Colors.white, size: 16),
                                  SizedBox(width: 6),
                                  Text(
                                    'VÀ',
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                      ],
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              const Color(0xFF3B82F6).withOpacity(0.08),
                              const Color(0xFF2563EB).withOpacity(0.08),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: const Color(0xFF3B82F6).withOpacity(0.2), width: 1.5),
                        ),
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                children: [
                                  CustomDropdown(
                                    value: condition.device.isEmpty ? null : condition.device,
                                    items: sampleDevices,
                                    hint: 'Chọn thiết bị',
                                    icon: Icons.devices_other,
                                    onChanged: (value) {
                                      setState(() {
                                        final idx = conditions.indexWhere((c) => c.id == condition.id);
                                        if (idx != -1 && value != null) {
                                          conditions[idx] = ConditionItem(
                                            id: condition.id,
                                            device: value,
                                            state: condition.state,
                                            operator: condition.operator,
                                          );
                                        }
                                      });
                                    },
                                  ),
                                  const SizedBox(height: 12),
                                  CustomDropdown(
                                    value: condition.state.isEmpty ? null : condition.state,
                                    items: const [
                                      'Mở',
                                      'Đóng',
                                      'Bật',
                                      'Tắt',
                                      'Phát hiện chuyển động',
                                      'Không có chuyển động',
                                      'Sáng',
                                      'Tối',
                                      'Nóng (>30°C)',
                                      'Lạnh (<20°C)',
                                    ],
                                    hint: 'Chọn trạng thái',
                                    icon: Icons.toggle_on,
                                    onChanged: (value) {
                                      if (value != null) {
                                        final stateMap = {
                                          'Mở': 'open',
                                          'Đóng': 'close',
                                          'Bật': 'on',
                                          'Tắt': 'off',
                                          'Phát hiện chuyển động': 'motion',
                                          'Không có chuyển động': 'no_motion',
                                          'Sáng': 'bright',
                                          'Tối': 'dark',
                                          'Nóng (>30°C)': 'hot',
                                          'Lạnh (<20°C)': 'cold',
                                        };
                                        setState(() {
                                          final idx = conditions.indexWhere((c) => c.id == condition.id);
                                          if (idx != -1) {
                                            conditions[idx] = ConditionItem(
                                              id: condition.id,
                                              device: condition.device,
                                              state: stateMap[value] ?? '',
                                              operator: condition.operator,
                                            );
                                          }
                                        });
                                      }
                                    },
                                  ),
                                ],
                              ),
                            ),
                            if (conditions.length > 1) ...[
                              const SizedBox(width: 12),
                              Container(
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [Color(0xFFEF4444), Color(0xFFDC2626)],
                                  ),
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(0xFFEF4444).withOpacity(0.3),
                                      blurRadius: 8,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: IconButton(
                                  onPressed: () => _removeCondition(condition.id),
                                  icon: const Icon(Icons.delete_outline, color: Colors.white, size: 22),
                                  padding: const EdgeInsets.all(10),
                                  constraints: const BoxConstraints(),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  );
                }),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Actions Section
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.grey.shade200, width: 1),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 20,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.flash_on, color: Color(0xFF8B5CF6), size: 22),
                        SizedBox(width: 8),
                        Text(
                          'Hành động (THÌ)',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Color(0xFF1F2937)),
                        ),
                      ],
                    ),
                    Container(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF8B5CF6), Color(0xFF7C3AED)],
                        ),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF8B5CF6).withOpacity(0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: TextButton.icon(
                        onPressed: _addAction,
                        icon: const Icon(Icons.add_circle, size: 18, color: Colors.white),
                        label: const Text(
                          'Thêm',
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                        ),
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                ...actions.map((action) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            const Color(0xFF8B5CF6).withOpacity(0.08),
                            const Color(0xFF7C3AED).withOpacity(0.08),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: const Color(0xFF8B5CF6).withOpacity(0.2), width: 1.5),
                      ),
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                CustomDropdown(
                                  value: action.device.isEmpty ? null : action.device,
                                  items: sampleDevices,
                                  hint: 'Chọn thiết bị',
                                  icon: Icons.devices_other,
                                  onChanged: (value) {
                                    setState(() {
                                      final idx = actions.indexWhere((a) => a.id == action.id);
                                      if (idx != -1 && value != null) {
                                        actions[idx] = ActionItem(
                                          id: action.id,
                                          device: value,
                                          action: action.action,
                                        );
                                      }
                                    });
                                  },
                                ),
                                const SizedBox(height: 12),
                                CustomDropdown(
                                  value: action.action.isEmpty ? null : action.action,
                                  items: const [
                                    'Bật',
                                    'Tắt',
                                    'Mở',
                                    'Đóng',
                                    'Tăng độ sáng',
                                    'Giảm độ sáng',
                                    'Phát nhạc',
                                    'Dừng',
                                  ],
                                  hint: 'Chọn hành động',
                                  icon: Icons.power_settings_new,
                                  onChanged: (value) {
                                    if (value != null) {
                                      final actionMap = {
                                        'Bật': 'on',
                                        'Tắt': 'off',
                                        'Mở': 'open',
                                        'Đóng': 'close',
                                        'Tăng độ sáng': 'increase',
                                        'Giảm độ sáng': 'decrease',
                                        'Phát nhạc': 'play',
                                        'Dừng': 'stop',
                                      };
                                      setState(() {
                                        final idx = actions.indexWhere((a) => a.id == action.id);
                                        if (idx != -1) {
                                          actions[idx] = ActionItem(
                                            id: action.id,
                                            device: action.device,
                                            action: actionMap[value] ?? '',
                                          );
                                        }
                                      });
                                    }
                                  },
                                ),
                              ],
                            ),
                          ),
                          if (actions.length > 1) ...[
                            const SizedBox(width: 12),
                            Container(
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [Color(0xFFEF4444), Color(0xFFDC2626)],
                                ),
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFFEF4444).withOpacity(0.3),
                                    blurRadius: 8,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: IconButton(
                                onPressed: () => _removeAction(action.id),
                                icon: const Icon(Icons.delete_outline, color: Colors.white, size: 22),
                                padding: const EdgeInsets.all(10),
                                constraints: const BoxConstraints(),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
          const SizedBox(height: 24),

          Container(
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF10B981), Color(0xFF059669)],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF10B981).withOpacity(0.4),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Row(
                      children: [
                        Icon(Icons.check_circle, color: Colors.white),
                        SizedBox(width: 8),
                        Text('Đã lưu kịch bản', style: TextStyle(fontWeight: FontWeight.w600)),
                      ],
                    ),
                    backgroundColor: const Color(0xFF10B981),
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 18),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                elevation: 0,
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.save, color: Colors.white, size: 24),
                  SizedBox(width: 10),
                  Text(
                    'Lưu kịch bản',
                    style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CustomDropdown extends StatefulWidget {
  final String? value;
  final List<String> items;
  final String hint;
  final IconData icon;
  final Function(String?) onChanged;

  const CustomDropdown({
    Key? key,
    required this.value,
    required this.items,
    required this.hint,
    required this.icon,
    required this.onChanged,
  }) : super(key: key);

  @override
  State<CustomDropdown> createState() => _CustomDropdownState();
}

class _CustomDropdownState extends State<CustomDropdown> {
  late OverlayEntry _overlayEntry;
  final LayerLink _layerLink = LayerLink();
  bool _isOpen = false;

  @override
  void dispose() {
    if (_isOpen) {
      _overlayEntry.remove();
    }
    super.dispose();
  }

  void _showDropdown() {
    _overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        width: 320,
        child: CompositedTransformFollower(
          link: _layerLink,
          showWhenUnlinked: false,
          offset: const Offset(0, 50),
          child: Material(
            elevation: 8,
            borderRadius: BorderRadius.circular(16),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.shade200, width: 1),
              ),
              constraints: const BoxConstraints(maxHeight: 300),
              child: ListView(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                children: widget.items.map((item) {
                  return ListTile(
                    title: Text(
                      item,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF1F2937),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    onTap: () {
                      widget.onChanged(item);
                      _hideDropdown();
                    },
                    hoverColor: const Color(0xFF3B82F6).withOpacity(0.1),
                  );
                }).toList(),
              ),
            ),
          ),
        ),
      ),
    );

    Overlay.of(context).insert(_overlayEntry);
    setState(() => _isOpen = true);
  }

  void _hideDropdown() {
    _overlayEntry.remove();
    setState(() => _isOpen = false);
  }

  @override
  Widget build(BuildContext context) {
    return CompositedTransformTarget(
      link: _layerLink,
      child: GestureDetector(
        onTap: () {
          if (_isOpen) {
            _hideDropdown();
          } else {
            _showDropdown();
          }
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: _isOpen ? const Color(0xFF3B82F6) : Colors.grey.shade200,
              width: _isOpen ? 2 : 1,
            ),
          ),
          child: Row(
            children: [
              Icon(widget.icon, color: const Color(0xFF3B82F6), size: 20),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  widget.value ?? widget.hint,
                  style: TextStyle(
                    fontSize: 14,
                    color: widget.value == null ? Colors.grey.shade400 : const Color(0xFF1F2937),
                    fontWeight: FontWeight.w600,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Icon(
                _isOpen ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                color: const Color(0xFF3B82F6),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ConditionItem {
  final String id;
  final String device;
  final String state;
  final String operator;

  ConditionItem({
    required this.id,
    required this.device,
    required this.state,
    required this.operator,
  });
}

class ActionItem {
  final String id;
  final String device;
  final String action;

  ActionItem({
    required this.id,
    required this.device,
    required this.action,
  });
}