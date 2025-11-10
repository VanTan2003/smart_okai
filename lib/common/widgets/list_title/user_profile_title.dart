import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:iconsax/iconsax.dart';
import 'package:project_okai/features/personalization/controllers/user_controller.dart';

import '../../../utils/constanst/colors.dart';
import '../../../utils/constanst/image_strings.dart';
import '../../../utils/constanst/responsive_size.dart';
import '../images/t_rounded_image.dart';
import '../shimmers/shimmer.dart';

class TUserProfileTitle extends StatelessWidget {
  const TUserProfileTitle({
    super.key,
    required this.onPressed,
  });

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    TResponsiveSize().init(context);

    final controller = UserController.instance;

    return ListTile(
      leading: Obx(() {
        final networkImage = controller.user.value.profilePicture;
        final image = networkImage.isNotEmpty ? networkImage : TImages.user;

        return controller.imageUploading.value
            ? TShimmerEffect(
          width: 50,
          height: 50,
          radius: 50,
        )
            : TRoundedImage(
          width: 50,
          height: 50,
          isNetworkImage: networkImage.isNotEmpty,
          fit: BoxFit.fill,
          imageUrl: image,
          borderRadius: 50,
        );
      }),
      title: Text(
        controller.user.value.userName,
        style: Theme.of(context).textTheme.headlineSmall!.apply(
          color: TColors.white,
        ).copyWith(
          fontSize: TResponsiveSize.getFontSize(16),
        ),
      ),
      subtitle: Text(
        controller.user.value.email,
        style: Theme.of(context).textTheme.bodyMedium!.apply(
          color: TColors.white,
        ).copyWith(
          fontSize: TResponsiveSize.getFontSize(12),
        ),
      ),
      trailing: IconButton(
        onPressed: onPressed,
        icon: Icon(
          Iconsax.edit,
          color: TColors.white,
          size: TResponsiveSize.getSpacing(24), // Responsive icon size
        ),
        iconSize: TResponsiveSize.getSpacing(24), // Ensure button size matches
      ),
      contentPadding: EdgeInsets.symmetric(
        horizontal: TResponsiveSize.getSpacing(16), // Responsive padding
        vertical: TResponsiveSize.getSpacing(8),
      ),
    );
  }
}