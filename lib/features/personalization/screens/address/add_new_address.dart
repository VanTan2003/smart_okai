import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../common/widgets/appbar/appbar.dart';
import '../../../../utils/constanst/sizes.dart';
import '../../controllers/address_controller.dart';
import '../../models/address_tool.dart';

class AddNewAddressScreen extends StatelessWidget {
  const AddNewAddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller=AddressController.instance;
    return Scaffold(
      appBar: TAppBar(
        showBackArrow: true,
        title: Obx(() => Text(controller.isEditMode ? 'tEditAddress'.tr : 'tAddnewaddress'.tr)),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(TSizes.defaultSpace),
          child: Form(
            key: controller.addressFormKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'tAddressnewm'.tr,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: TSizes.spaceBtwSections),
                TextFormField(
                  controller: controller.name,
                  decoration: InputDecoration(
                      prefixIcon: const Icon(Iconsax.user), labelText: 'tFullName'.tr),
                ),
                const SizedBox(height: TSizes.spaceBtwInputFields),
                TextFormField(
                  controller: controller.phoneNumber,
                  decoration: InputDecoration(
                      prefixIcon: const Icon(Iconsax.mobile),
                      labelText: 'tPhoneNo'.tr),
                ),
                const SizedBox(height: TSizes.spaceBtwInputFields),

                Obx(
                      () => DropdownButtonFormField2<Province>(
                    value: controller.selectedProvince.value,
                    isExpanded: true,
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Iconsax.building_4),
                      labelText: 'tCity'.tr,
                    ),
                    items: controller.provinces
                        .map((item) => DropdownMenuItem<Province>(
                      value: item,
                      child: Text(item.name, style: const TextStyle(fontSize: 14)),
                    ))
                        .toList(),
                    onChanged: (value) => controller.onProvinceSelected(value),
                    dropdownStyleData: DropdownStyleData(
                      maxHeight: 350,
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(15)),
                    ),
                    menuItemStyleData: const MenuItemStyleData(height: 40),
                    dropdownSearchData: DropdownSearchData(
                      searchController: controller.provinceSearchController,
                      searchInnerWidgetHeight: 50,
                      searchInnerWidget: Padding(
                        padding: const EdgeInsets.only(top: 8, bottom: 4, right: 8, left: 8),
                        child: TextFormField(
                          controller: controller.provinceSearchController,
                          decoration: InputDecoration(
                            isDense: true,
                            contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                            hintText: 'Tìm kiếm Tỉnh/Thành...'.tr,
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                        ),
                      ),
                      searchMatchFn: (item, searchValue) {
                        return item.value!.name.toLowerCase().contains(searchValue.toLowerCase());
                      },
                    ),
                    onMenuStateChange: (isOpen) {
                      if (!isOpen) controller.provinceSearchController.clear();
                    },
                  ),
                ),
                const SizedBox(height: TSizes.spaceBtwInputFields),

                Obx(
                      () => DropdownButtonFormField2<District>(
                    value: controller.selectedDistrict.value,
                    isExpanded: true,
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Iconsax.map),
                      labelText: 'tDistrict'.tr,
                    ),
                    items: controller.districts
                        .map((item) => DropdownMenuItem<District>(
                      value: item,
                      child: Text(item.name, style: const TextStyle(fontSize: 14)),
                    ))
                        .toList(),
                    onChanged: (value) => controller.onDistrictSelected(value),
                    dropdownStyleData: DropdownStyleData(
                      maxHeight: 350,
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(15)),
                    ),
                    menuItemStyleData: const MenuItemStyleData(height: 40),
                    dropdownSearchData: DropdownSearchData(
                      searchController: controller.districtSearchController,
                      searchInnerWidgetHeight: 50,
                      searchInnerWidget: Padding(
                        padding: const EdgeInsets.only(top: 8, bottom: 4, right: 8, left: 8),
                        child: TextFormField(
                          controller: controller.districtSearchController,
                          decoration: InputDecoration(
                            isDense: true,
                            contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                            hintText: 'Tìm kiếm Quận/Huyện...'.tr,
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                        ),
                      ),
                      searchMatchFn: (item, searchValue) {
                        return item.value!.name.toLowerCase().contains(searchValue.toLowerCase());
                      },
                    ),
                    onMenuStateChange: (isOpen) {
                      if (!isOpen) controller.districtSearchController.clear();
                    },
                  ),
                ),
                const SizedBox(height: TSizes.spaceBtwInputFields),

                Obx(
                      () => DropdownButtonFormField2<Ward>(
                    value: controller.selectedWard.value,
                    isExpanded: true,
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Iconsax.location_tick),
                      labelText: 'tCommune'.tr,
                    ),
                    items: controller.wards
                        .map((item) => DropdownMenuItem<Ward>(
                      value: item,
                      child: Text(item.name, style: const TextStyle(fontSize: 14)),
                    ))
                        .toList(),
                    onChanged: (value) {
                      controller.selectedWard.value = value;
                    },
                    dropdownStyleData: DropdownStyleData(
                      maxHeight: 350,
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(15)),
                    ),
                    menuItemStyleData: const MenuItemStyleData(height: 40),
                    dropdownSearchData: DropdownSearchData(
                      searchController: controller.wardSearchController,
                      searchInnerWidgetHeight: 50,
                      searchInnerWidget: Padding(
                        padding: const EdgeInsets.only(top: 8, bottom: 4, right: 8, left: 8),
                        child: TextFormField(
                          controller: controller.wardSearchController,
                          decoration: InputDecoration(
                            isDense: true,
                            contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                            hintText: 'Tìm kiếm Xã/Phường...'.tr,
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                        ),
                      ),
                      searchMatchFn: (item, searchValue) {
                        return item.value!.name.toLowerCase().contains(searchValue.toLowerCase());
                      },
                    ),
                    onMenuStateChange: (isOpen) {
                      if (!isOpen) controller.wardSearchController.clear();
                    },
                  ),
                ),
                const SizedBox(height: TSizes.spaceBtwInputFields),

                TextFormField(
                  controller: controller.street,
                  decoration: InputDecoration(
                      prefixIcon: const Icon(Iconsax.signpost),
                      labelText: 'tStreetName'.tr),
                ),
                const SizedBox(height: TSizes.defaultSpace),
                Obx(
                      () => controller.isEditMode
                      ? Column(
                    children: [
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () => controller.saveOrUpdateAddress(),
                          child: Text('tSave'.tr),
                        ),
                      ),
                      const SizedBox(height: TSizes.spaceBtwItems),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton(
                          onPressed: () => controller.deleteAddress(),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.red,
                            side: const BorderSide(color: Colors.red),
                          ),
                          child: Text('tDelete'.tr),
                        ),
                      ),
                    ],
                  )
                      : SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => controller.addNewAddressed(),
                      child: Text('tSave'.tr),
                    ),
                  ),
                ),
              ], 
            ),
          ),
        ),
      ),
    );
  }
}