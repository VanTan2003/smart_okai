import 'dart:convert';
import 'package:get/get.dart';
import 'package:project_okai/features/personalization/models/address_model.dart';
import 'package:project_okai/utils/popups/loader.dart';
import '../../../common/widgets/list_title/section_heading.dart';
import '../../../data/repositories/address/address_reppository.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:project_okai/features/personalization/models/address_tool.dart';

import '../../../utils/constanst/image_strings.dart';
import '../../../utils/constanst/sizes.dart';
import '../../../utils/helpers/cloud_helper_funcions.dart';
import '../../../utils/helpers/network_manager.dart';
import '../../../utils/popups/full_screen_loader.dart';
import '../screens/address/add_new_address.dart';
import '../screens/address/widgets/single_address.dart';

class AddressController extends GetxController {
  static AddressController get instance => Get.find();

  final name = TextEditingController();
  final phoneNumber = TextEditingController();
  final street = TextEditingController();
  final addressFormKey = GlobalKey<FormState>();

  final provinces = <Province>[].obs;
  final districts = <District>[].obs;
  final wards = <Ward>[].obs;

  final selectedProvince = Rx<Province?>(null);
  final selectedDistrict = Rx<District?>(null);
  final selectedWard = Rx<Ward?>(null);

  final provinceSearchController = TextEditingController();
  final districtSearchController = TextEditingController();
  final wardSearchController = TextEditingController();

  final Rx<AddressModel> selectedAddress = AddressModel.empty().obs;
  final addressRepository = Get.put(AddressReppository());

  final Rx<AddressModel?> addressToEdit = Rx<AddressModel?>(null);
  bool get isEditMode => addressToEdit.value != null;

  RxBool refreshData = true.obs;

  @override
  void onInit() {
    super.onInit();
    loadAddressData();
  }

  Future<void> loadAddressData() async {
    final String response = await rootBundle.loadString('assets/tree.json');
    final data = await json.decode(response) as Map<String, dynamic>;

    List<Province> loadedProvinces = [];
    data.forEach((provinceCode, provinceData) {
      Map<String, District> loadedDistricts = {};
      (provinceData['quan-huyen'] as Map<String, dynamic>).forEach((districtCode, districtData) {
        Map<String, Ward> loadedWards = {};
        (districtData['xa-phuong'] as Map<String, dynamic>).forEach((wardCode, wardData) {
          loadedWards[wardCode] = Ward(code: wardCode, name: wardData['name_with_type']);
        });
        loadedDistricts[districtCode] = District(code: districtCode, name: districtData['name_with_type'], wards: loadedWards);
      });
      loadedProvinces.add(Province(code: provinceCode, name: provinceData['name_with_type'], districts: loadedDistricts));
    });

    provinces.assignAll(loadedProvinces);
  }

  void onProvinceSelected(Province? value) {
    selectedProvince.value = value;
    districts.assignAll(value?.districts.values.toList() ?? []);
    selectedDistrict.value = null;
    wards.clear();
    selectedWard.value = null;
  }

  void onDistrictSelected(District? value) {
    selectedDistrict.value = value;
    wards.assignAll(value?.wards.values.toList() ?? []);
    selectedWard.value = null;
  }


  Future<List<AddressModel>> getAllUserAddress() async{
    try{
      final addresses= await addressRepository.fetchUserAddresses();
      selectedAddress.value=addresses.firstWhere((element) => element.selectedAddress, orElse: ()=>AddressModel.empty());
      return addresses;
    }catch(e){
      TLoaders.errorSnackBar(title: 'tAddressnot'.tr,message: e.toString());
      return [];
    }
  }
  Future selectAddress(AddressModel newSelecteAddress) async{
    try{
      if(selectedAddress.value.id.isNotEmpty){
        await addressRepository.updateSelectedField(selectedAddress.value.id, false);
      }

      newSelecteAddress.selectedAddress=true;
      selectedAddress.value=newSelecteAddress;

      await addressRepository.updateSelectedField(selectedAddress.value.id, true);

    }catch(e){
      TLoaders.errorSnackBar(title: 'tErrorin'.tr,message: e.toString());
    }
  }
  Future addNewAddressed() async{
    try{
      TFullScreenLoader.openLoadingDialog(
        'tStoringAdd'.tr,
        TImages.docerAnimation,
      );

      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        TFullScreenLoader.stopLoading();
        return;
      }

      if (!addressFormKey.currentState!.validate()) {
        TFullScreenLoader.stopLoading();
        return;
      }
      final address = AddressModel(
        id: '',
        name: name.text.trim(),
        phoneNumber: phoneNumber.text.trim(),
        city: selectedProvince.value?.name ?? '',
        district: selectedDistrict.value?.name ?? '',
        commune: selectedWard.value?.name ?? '',
        streetname: street.text.trim(),
        selectedAddress: true,
      );
      final id=await addressRepository.addAddress(address);

      address.id=id;
      await selectedAddress(address);

      TFullScreenLoader.stopLoading();

      TLoaders.successSnackBar(
        title: 'tCongratulations'.tr,
        message: 'tYourAddress'.tr,
      );

      refreshData.toggle();

      resetFormFields();

      Navigator.of(Get.context!).pop();

    }catch(e){
      TFullScreenLoader.stopLoading();
      TLoaders.errorSnackBar(title: 'Notification11'.tr,message: e.toString());
    }
  }
  void startEditAddress(AddressModel address) async {
    addressToEdit.value = address;

    name.text = address.name;
    phoneNumber.text = address.phoneNumber;
    street.text = address.streetname;

    if (provinces.isNotEmpty) {
      final province = provinces.firstWhere((p) => p.name == address.city, orElse: () => provinces.first);
      onProvinceSelected(province);
      if (districts.isNotEmpty) {
        final district = districts.firstWhere((d) => d.name == address.district, orElse: () => districts.first);
        onDistrictSelected(district);
        if(wards.isNotEmpty){
          final ward = wards.firstWhere((w) => w.name == address.commune, orElse: () => wards.first);
          selectedWard.value = ward;
        }
      }
    }
    Get.to(() => const AddNewAddressScreen());
  }
  void deleteAddress() async {
    if (addressToEdit.value == null) return;
    final addressId = addressToEdit.value!.id;

    try {
      Get.defaultDialog(
        title: 'tDeleteAddress'.tr,
        middleText: 'tAreYouSureDelete'.tr,
        titlePadding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
        contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              backgroundColor: Colors.transparent,
              side: const BorderSide(color: Colors.grey, width: 1),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            child: Text(
              'tCancel'.tr,
              style: const TextStyle(color: Colors.grey, fontSize: 14),
            ),
          ),
          const SizedBox(width: 10),
          ElevatedButton(
            onPressed: () async {
              Get.back();
              TFullScreenLoader.openLoadingDialog(
                'tDeletingAddress'.tr,
                TImages.docerAnimation,
              );

              await addressRepository.deleteAddress(addressId);
              TFullScreenLoader.stopLoading();

              TLoaders.successSnackBar(
                title: 'tCongratulations'.tr,
                message: 'tAddressDeleted'.tr,
              );

              refreshData.toggle();
              resetFormFields();
              Navigator.of(Get.context!).pop();
            },
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              backgroundColor: Colors.deepPurple[300],
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              elevation: 0,
            ),
            child: Text(
              'tDelete'.tr,
              style: const TextStyle(color: Colors.white, fontSize: 14),
            ),
          ),
        ],
      );
    } catch(e) {
      TFullScreenLoader.stopLoading();
      TLoaders.errorSnackBar(title: 'Notification11'.tr, message: e.toString());
    }
  }

  Future saveOrUpdateAddress() async {
    try {
      TFullScreenLoader.openLoadingDialog('tSavingAddress'.tr, TImages.docerAnimation);

      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        TFullScreenLoader.stopLoading();
        return;
      }

      if (!addressFormKey.currentState!.validate()) {
        TFullScreenLoader.stopLoading();
        return;
      }

      if (isEditMode) {
        final address = AddressModel(
          id: addressToEdit.value!.id,
          name: name.text.trim(),
          phoneNumber: phoneNumber.text.trim(),
          city: selectedProvince.value?.name ?? '',
          district: selectedDistrict.value?.name ?? '',
          commune: selectedWard.value?.name ?? '',
          streetname: street.text.trim(),
          selectedAddress: addressToEdit.value!.selectedAddress,
        );
        await addressRepository.updateAddress(address);
      } else {
        final address = AddressModel(
          id: '',
          name: name.text.trim(),
          phoneNumber: phoneNumber.text.trim(),
          city: selectedProvince.value?.name ?? '',
          district: selectedDistrict.value?.name ?? '',
          commune: selectedWard.value?.name ?? '',
          streetname: street.text.trim(),
          selectedAddress: true,
        );
        final id = await addressRepository.addAddress(address);
        address.id = id;
        await selectAddress(address);
      }

      TFullScreenLoader.stopLoading();
      TLoaders.successSnackBar(
        title: 'tCongratulations'.tr,
        message: 'tYourAddress'.tr,
      );

      refreshData.toggle();
      resetFormFields();

      Navigator.of(Get.context!).pop();
    } catch(e){
      TFullScreenLoader.stopLoading();
      TLoaders.errorSnackBar(title: 'Notification11'.tr,message: e.toString());
    }
  }
  Future<dynamic> selectNewAddressPopup(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) =>
      Container(
        height: MediaQuery.of(context).size.height * 0.6,
        padding: const EdgeInsets.all(TSizes.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const TSectionHeading(title: 'Select Address', showActionButton: false),
            const SizedBox(height: TSizes.spaceBtwItems,),

            Expanded(
              child: FutureBuilder(
                future: getAllUserAddress(),
                builder: (_, snapshot) {
                  final response = TCloudHelperFunctions.checkMultiRecordState(snapshot: snapshot);
                  if (response != null) return response;

                  return ListView.builder(
                    shrinkWrap: true,
                    itemCount: snapshot.data!.length,
                    itemBuilder: (_, index) => TSingleAddress(
                      addressModel: snapshot.data![index],
                      onTap: () async {
                        await selectAddress(snapshot.data![index]);
                        Get.back();
                      },
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: TSizes.defaultSpace),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(onPressed: () => Get.to(() => const AddNewAddressScreen()), child: const Text('Add new address')),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void onClose() {
    resetFormFields();
    super.onClose();
  }

  void resetFormFields() {
    name.clear();
    phoneNumber.clear();
    street.clear();
    selectedProvince.value = null;
    selectedDistrict.value = null;
    selectedWard.value = null;
    districts.clear();
    wards.clear();
    addressToEdit.value = null;
  }
}
