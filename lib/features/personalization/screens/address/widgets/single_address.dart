import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:project_okai/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:project_okai/features/personalization/controllers/address_controller.dart';
import 'package:project_okai/features/personalization/models/address_model.dart';
import 'package:project_okai/utils/constanst/colors.dart';
import 'package:project_okai/utils/constanst/sizes.dart';
import 'package:project_okai/utils/helpers/helper_functions.dart';

class TSingleAddress extends StatelessWidget {
  const TSingleAddress({
    super.key,
    required this.addressModel,
    required this.onTap,
    this.isSelected = false,
  });

  final AddressModel addressModel;
  final VoidCallback onTap;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final controller = AddressController.instance;
    final dark = THelperFunctions.isDarkMode(context);

    final isHighlighted = isSelected || addressModel.selectedAddress;

    return InkWell(
      onTap: onTap,
      child: TRoundedContainer(
        padding: const EdgeInsets.all(TSizes.md),
        width: double.infinity,
        showBorder: true,
        backgroundColor: isHighlighted ? TColors.primary.withOpacity(0.5) : Colors.transparent,
        borderColor: isHighlighted ? Colors.transparent : dark ? TColors.darkerGrey : TColors.grey,
        margin: const EdgeInsets.only(bottom: TSizes.spaceBtwItems),
        child: Stack(
          children: [
            Positioned(
              right: 13,
              top: 0,
              child: Icon(
                addressModel.selectedAddress ? Iconsax.tick_circle5 : null,
                color: isHighlighted ? (dark ? TColors.light : TColors.dark) : null,
              ),
            ),
            Positioned(
              right: 3,
              bottom: 0,
              child: GestureDetector(
                onTap: () => controller.startEditAddress(addressModel),
                child: Container(
                  color: Colors.transparent,
                  padding: const EdgeInsets.only(top: 10, left: 10),
                  child: const Icon(Iconsax.edit, size: 20),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 40.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    addressModel.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: TSizes.sm / 2),
                  Text(
                    addressModel.phoneNumber,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: TSizes.sm / 2),
                  Text(
                    addressModel.toString(),
                    softWrap: true,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}