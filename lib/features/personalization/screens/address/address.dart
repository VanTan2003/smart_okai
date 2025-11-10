import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:project_okai/features/personalization/controllers/address_controller.dart';
import 'package:project_okai/features/personalization/screens/address/widgets/single_address.dart';
import 'package:project_okai/utils/helpers/cloud_helper_funcions.dart';

import '../../../../common/widgets/appbar/appbar.dart';
import '../../../../utils/constanst/colors.dart';
import '../../../../utils/constanst/sizes.dart';
import 'add_new_address.dart';

class UserAddressScreen extends StatelessWidget {
  const UserAddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller= AddressController.instance;
    return Scaffold(
       floatingActionButton: FloatingActionButton(
           onPressed: ()=>Get.to(()=> const AddNewAddressScreen()),
           child: Icon(Iconsax.add,color: TColors.white,),
           backgroundColor:TColors.primary,
       ),
       appBar: TAppBar(
         showBackArrow: true,
         title: Text('tAddress'.tr,style: Theme.of(context).textTheme.headlineSmall,),
       ),
      body: SingleChildScrollView(
        child: Padding(
            padding: EdgeInsets.all(TSizes.defaultSpace),
            child: Column(
              children: [
                 Obx(
                 ()=> FutureBuilder(
                     key: Key(controller.refreshData.value.toString()),
                     future: controller.getAllUserAddress(),
                     builder: (context, snapshot) {
                       final reponse=TCloudHelperFunctions.checkMultiRecordState(snapshot: snapshot);
                       if(reponse != null) return reponse;
                   
                       final addresses=snapshot.data!;
                       return ListView.builder(
                         shrinkWrap: true,
                         itemCount: addresses.length,
                         itemBuilder: (_, index)=> TSingleAddress(addressModel: addresses[index],onTap: ()=> controller.selectedAddress(addresses[index]),));
                     }
                   ),
                 )
              ],
            ),
        ),
      ),
    );
  }
}
