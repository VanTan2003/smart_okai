import 'package:flutter/cupertino.dart';

import '../../../../utils/constanst/colors.dart';
import '../../../../utils/constanst/responsive_size.dart';
import '../curved_edges/curved_edges_widget.dart';
import 'circular_container.dart';

class TPrimaryHeaderContainer extends StatelessWidget {
  const TPrimaryHeaderContainer({
    super.key, required this.child,
  });
  final Widget child;
  @override
  Widget build(BuildContext context) {
    TResponsiveSize().init(context);
    return TCurvedEdgeWidget(
      child: Container(
            color: TColors.primary,
              child: Stack(
                children: [
                  Positioned(top: TResponsiveSize.getWidth(-150), right: TResponsiveSize.getHeight(-250),child: TCircularContainer(backgroundColor: TColors.textWhite.withOpacity(0.1),)),
                  Positioned(top: TResponsiveSize.getWidth(100), right: TResponsiveSize.getHeight(-300),child: TCircularContainer(backgroundColor: TColors.textWhite.withOpacity(0.1),)),
                  child
                ],
              ),
          ),
    );
  }
}