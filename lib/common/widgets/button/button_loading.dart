import 'package:flutter/material.dart';

import '../../../utils/constanst/responsive_size.dart';


class ButtonLoadingWidget extends StatelessWidget {
  const ButtonLoadingWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    TResponsiveSize().init(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          width: TResponsiveSize.getWidth(20),
          height: TResponsiveSize.getHeight(20),
          child: CircularProgressIndicator(color: Colors.white),
        ),
        SizedBox(width: TResponsiveSize.getWidth(10)),
        Text("Loading...")
      ],
    );
  }
}
