import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_okai/features/personalization/screens/profile/widgets/profile_menu.dart';

import '../../../../common/widgets/appbar/appbar.dart';
import '../../../../common/widgets/images/t_rounded_image.dart';
import '../../../../common/widgets/list_title/section_heading.dart';
import '../../../../common/widgets/shimmers/shimmer.dart';
import '../../../../utils/constanst/image_strings.dart';
import '../../../../utils/constanst/sizes.dart';
import '../../controllers/user_controller.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userController = Get.put(UserController());;
    return Scaffold(
      appBar: TAppBar(
        showBackArrow: true,
        title: Text('tProfile'.tr),
      ),
      body: SingleChildScrollView(
        child: Container(
            padding: const EdgeInsets.all(TSizes.defaultSpace),
            child: Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  child: Column(
                    children: [
                      Obx(() {
                        final networkImage = userController.user.value.profilePicture;
                        final image = networkImage.isNotEmpty ? networkImage : TImages.user;
                        return userController.imageUploading.value
                            ? const TShimmerEffect(width: 80, height: 80, radius: 100)
                            : TRoundedImage(width: 80, height: 80, isNetworkImage: networkImage.isNotEmpty,fit: BoxFit.fill, imageUrl: image,borderRadius: 50,);
                      }),
                      TextButton(onPressed:userController.imageUploading.value ? () {} : () => userController.uploadUserProfilePicture(),child: Text('tProfileChange'.tr)),
                    ],
                  ),
                ),
                ///Details
                const SizedBox(height: TSizes.spaceBtwItems/2,),
                const Divider(),
                const SizedBox(height: TSizes.spaceBtwItems,),
                TSectionHeading(title: 'tProfileInfor'.tr, showActionButton: false),
                const SizedBox(height: TSizes.spaceBtwItems * 2,),
                /// -- Form
                ProfileFormScreen(),
              ],
            )
        ),
      ),
    );
  }
}
