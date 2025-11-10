import 'package:flutter/material.dart';
import '../../../utils/helpers/helper_functions.dart';

class TProductPriceText extends StatelessWidget {
  const TProductPriceText({
    super.key,
    this.currencySign = 'đ',
    required this.price,
    this.isLarge = false,
    this.maxLines = 1,
    this.lineThrough = false,
  });

  final String currencySign;
  final double price;
  final int maxLines;
  final bool isLarge;
  final bool lineThrough;

  @override
  Widget build(BuildContext context) {

    return Text(
      THelperFunctions.formatCurrency(price),
      maxLines: maxLines,
      overflow: TextOverflow.ellipsis,
      style: isLarge
          ? Theme.of(context).textTheme.titleLarge!.apply(
        decoration: lineThrough ? TextDecoration.lineThrough : null,
        color: Colors.red,
      )
          : Theme.of(context).textTheme.titleMedium!.apply(
        decoration: lineThrough ? TextDecoration.lineThrough : null,
        color: Colors.red,
      ),
    );
  }
}