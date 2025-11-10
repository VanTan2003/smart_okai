import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:project_okai/utils/constanst/colors.dart';
import 'package:project_okai/utils/helpers/helper_functions.dart';

class TCartAddAndRemoveItem extends StatefulWidget {
  const TCartAddAndRemoveItem({
    super.key,
    this.width = 32,
    this.height = 32,
    this.iconSize = 18,
    required this.quantity,
    this.addBackgroundColor,
    this.removeBackgroundColor,
    this.removeForegroundColor,
    required this.add,
    required this.remove,
    required this.onUpdateQuantity,
  });

  final double width, height, iconSize;
  final int quantity;
  final Color? addBackgroundColor, removeBackgroundColor, removeForegroundColor;
  final VoidCallback add, remove;
  final Function(int) onUpdateQuantity;

  @override
  State<TCartAddAndRemoveItem> createState() => _TCartAddAndRemoveItemState();
}

class _TCartAddAndRemoveItemState extends State<TCartAddAndRemoveItem> {
  late final TextEditingController _controller;
  late final FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.quantity.toString());
    _focusNode = FocusNode();

    _focusNode.addListener(() {
      if (!_focusNode.hasFocus) {
        _updateQuantityFromTextField();
      }
    });
  }

  @override
  void didUpdateWidget(covariant TCartAddAndRemoveItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.quantity != oldWidget.quantity) {
      _controller.text = widget.quantity.toString();
      _controller.selection =
          TextSelection.fromPosition(
              TextPosition(offset: _controller.text.length));
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _updateQuantityFromTextField() {
    final newQuantity = int.tryParse(_controller.text);

    if (newQuantity != null && newQuantity > 0) {
      widget.onUpdateQuantity(newQuantity);

      Future.delayed(const Duration(milliseconds: 100), () {
        _controller.text = widget.quantity.toString();
        _controller.selection = TextSelection.fromPosition(
          TextPosition(offset: _controller.text.length),
        );
      });
    } else {
      _controller.text = widget.quantity.toString();
    }
  }

  double _getFontSize(int qty) {
    if (qty >= 1000) return 10.0;
    if (qty >= 100) return 12.0;
    if (qty >= 10) return 14.0;
    return 16.0;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFunctions.isDarkMode(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: widget.width,
          height: widget.height,
          child: IconButton(
            padding: EdgeInsets.zero,
            onPressed: widget.remove,
            style: IconButton.styleFrom(
              backgroundColor: widget.removeBackgroundColor,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(100),
                  bottomLeft: Radius.circular(100),
                ),
              ),
            ),
            icon: Icon(
              Icons.remove,
              size: widget.iconSize,
              color: widget.removeForegroundColor ??
                  (isDark ? TColors.white : TColors.black),
            ),
          ),
        ),

        Container(
          padding: EdgeInsets.only(top: 4),
          width: 40,
          height: widget.height,
          color: isDark ? TColors.darkerGrey : TColors.light,
          child: TextField(
            controller: _controller,
            focusNode: _focusNode,
            textAlign: TextAlign.center,
            textAlignVertical: TextAlignVertical.center,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            style: Theme
                .of(context)
                .textTheme
                .titleSmall
                ?.copyWith(
              fontSize: _getFontSize(widget.quantity),
            ),
            decoration: const InputDecoration(
              isCollapsed: true,
              border: InputBorder.none,
              focusedBorder: InputBorder.none,
              enabledBorder: InputBorder.none,
            ),
            onSubmitted: (value) {
              _updateQuantityFromTextField();
            },
          ),
        ),

        SizedBox(
          width: widget.width,
          height: widget.height,
          child: IconButton(
            padding: EdgeInsets.zero,
            onPressed: widget.add,
            style: IconButton.styleFrom(
              backgroundColor: widget.addBackgroundColor,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(100),
                  bottomRight: Radius.circular(100),
                ),
              ),
            ),
            icon: Icon(
              Icons.add,
              size: widget.iconSize,
              color: TColors.white,
            ),
          ),
        ),
      ],
    );
  }
}