import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../utils/formatters/formatters.dart';

class AddressModel {
  String id;
  final String name;
  final String phoneNumber;
  final String city;
  final String district;
  final String commune;
  final String streetname;
  final DateTime? dateTime;
  bool selectedAddress;

  AddressModel({
    required this.id,
    required this.name,
    required this.phoneNumber,
    required this.city,
    required this.district,
    required this.commune,
    required this.streetname,
    this.dateTime,
    this.selectedAddress = true
  });

  String get formatterPhoneno => TFormatter.formatPhoneNumber(phoneNumber);

  static AddressModel empty()=> AddressModel(id:'',name: '', phoneNumber:  '', city:  '', district:  '', commune:  '', streetname:  '');

  Map<String, dynamic> toJson() {
    return {
      'Id': id,
      'Name': name,
      'PhoneNumber': phoneNumber,
      'City': city,
      'District': district,
      'Commune': commune,
      'Streetname': streetname,
      'DateTime': DateTime.now(),
      'SelectedAddress': selectedAddress,
    };
  }

  factory AddressModel.fromMap(Map<String, dynamic> data) {
    return AddressModel(
      id: data['Id'] as String,
      name: data['Name'] as String,
      phoneNumber: data['PhoneNumber'] as String,
      city: data['City'] as String,
      district: data['District'] as String,
      commune: data['Commune'] as String,
      streetname: data['Streetname'] as String,
      selectedAddress: data['SelectedAddress'] as bool,
      dateTime: (data['DateTime'] as Timestamp).toDate(),
    );
  }
  factory AddressModel.fromDocumentSnapshot(DocumentSnapshot snapshot) {
    final data = snapshot.data() as Map<String, dynamic>;
    return AddressModel(
      id: snapshot.id,
      name: data['Name'] ?? '',
      phoneNumber: data['PhoneNumber'] ?? '',
      city: data['City'] ?? '',
      district: data['District'] ?? '',
      commune: data['Commune'] ?? '',
      streetname: data['Streetname'] ?? '',
      dateTime: (data['DateTime'] as Timestamp).toDate(),
      selectedAddress: data['SelectedAddress'] as bool,
    );
  }

  @override
  String toString() {
    return '$streetname, $commune, $district, $city';
  }
}