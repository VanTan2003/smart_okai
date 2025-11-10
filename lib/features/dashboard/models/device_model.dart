import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class Device {
  final int id;
  final Map<String, String> name;
  final String type;
  final bool isOn;
  final Map<String, String> room;
  final Map<String, String> lastActive;

  Device({
    required this.id,
    required this.name,
    required this.type,
    required this.isOn,
    required this.room,
    required this.lastActive,
  });

  String getLocalizedName() {
    return name[Get.locale?.languageCode] ?? name['en'] ?? '';
  }

  String getLocalizedRoom() {
    return room[Get.locale?.languageCode] ?? room['en'] ?? '';
  }

  String getLocalizedLastActive() {
    return lastActive[Get.locale?.languageCode] ?? lastActive['en'] ?? '';
  }

  Device copyWith({
    int? id,
    Map<String, String>? name,
    String? type,
    bool? isOn,
    Map<String, String>? room,
    Map<String, String>? lastActive,
  }) {
    return Device(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      isOn: isOn ?? this.isOn,
      room: room ?? this.room,
      lastActive: lastActive ?? this.lastActive,
    );
  }
}
class Scene {
  final int id;
  final Map<String, String> name;
  final bool active;
  final Map<String, String> description;

  Scene({
    required this.id,
    required this.name,
    required this.active,
    required this.description,
  });

  String getLocalizedName() {
    return name[Get.locale?.languageCode] ?? name['en'] ?? '';
  }

  String getLocalizedDescription() {
    return description[Get.locale?.languageCode] ?? description['en'] ?? '';
  }

  Scene copyWith({
    int? id,
    Map<String, String>? name,
    bool? active,
    Map<String, String>? description,
  }) {
    return Scene(
      id: id ?? this.id,
      name: name ?? this.name,
      active: active ?? this.active,
      description: description ?? this.description,
    );
  }
}

class Promotion {
  final int id;
  final String title;
  final String description;
  final String expiry;
  final bool urgent;
  final String discount;

  Promotion({
    required this.id,
    required this.title,
    required this.description,
    required this.expiry,
    required this.urgent,
    required this.discount,
  });
}

class Message {
  final int id;
  final String sender;
  final String message;
  final String time;
  final bool unread;
  final String type;

  Message({
    required this.id,
    required this.sender,
    required this.message,
    required this.time,
    required this.unread,
    required this.type,
  });

  Message copyWith({
    int? id,
    String? sender,
    String? message,
    String? time,
    bool? unread,
    String? type,
  }) {
    return Message(
      id: id ?? this.id,
      sender: sender ?? this.sender,
      message: message ?? this.message,
      time: time ?? this.time,
      unread: unread ?? this.unread,
      type: type ?? this.type,
    );
  }
}