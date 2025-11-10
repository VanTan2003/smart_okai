import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../utils/formatters/formatters.dart';

class UserModel {
  final String id;
  String userName;
  final String email;
  String phoneNumber;
  String profilePicture;
  final List<String> favourites;

  UserModel({
    required this.id,
    required this.userName,
    required this.email,
    required this.phoneNumber,
    required this.profilePicture,
    required this.favourites,
  });

  String get formatterPhoneno => TFormatter.formatPhoneNumber(phoneNumber);

  static String generateUsername(String userName) {
    if (userName.isEmpty) {
      return "Guest";
    }
    return userName.trim();
  }

  static UserModel empty() => UserModel(
    id: '',
    userName: '',
    email: '',
    phoneNumber: '',
    profilePicture: '',
    favourites: [],
  );

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userName': userName,
      'email': email,
      'phoneNumber': phoneNumber,
      'profilePicture': profilePicture,
      "favourites": favourites,
    };
  }

  /// Factory method to create a UserModel from a Firebase document snapshot.
  factory UserModel.fromSnapshot(
      DocumentSnapshot<Map<String, dynamic>> document) {
    if (document.data() != null) {
      final data = document.data()!;
      return UserModel(
        id: document.id,
        userName: data['userName'] ?? '',
        email: data['email'] ?? '',
        phoneNumber: data['phoneNumber'] ?? '',
        profilePicture: data['profilePicture'] ?? '',
        favourites: List<String>.from(data["favourites"] ?? []),
      );
    } else {
      return UserModel.empty();
    }
  }
}
