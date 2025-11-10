// import 'package:cloud_firestore/cloud_firestore.dart';
//
// Future<void> addProduct() async {
//   final productRef = FirebaseFirestore.instance.collection("Products").doc("pin_feliz_s_72v_45ah");
//
//   await productRef.set({
//     "name": {
//       "vi": "PIN Xe Máy Điện Feliz S - 72V 45AH LFP Bỏ Cốp Tiện Dụng",
//       "en": "Electric Motorcycle Battery Feliz S - 72V 45AH LFP Conveniently Removable"
//     },
//     "description": {
//       "vi": "PIN ĐÚT CỐP – cắm là chạy, tăng thêm 90–100 km mỗi lần sạc mà không cần đụng chạm xe zin; giá 7.990.000 VNĐ (đã gồm bảo hành). Pin vừa khít cốp, jack cắm gọn, tài xế Xanh tự lắp khoảng 5 phút; sạc như pin zin, dùng sạc 1000W chỉ 5–6 giờ là đầy.\n\nBảo hành chống nước 12 tháng, lỗi đổi mới 1:1 và cam kết mua lại khi không còn nhu cầu. Lưu ý: pin chạy song song, không phải pin dự phòng — khi pin zin hết điện, xe vẫn không chạy dù pin phụ còn.",
//       "en": "TRUNK BATTERY - plug and play, adds 90-100 km of range per charge without modifying the original bike; price 7,990,000 VND (warranty included). The battery fits perfectly in the trunk, has a compact jack, can be self-installed in ~5 minutes; charges like the original battery, fully charged in just 5-6 hours with a 1000W charger.\n\n12-month water resistance warranty, 1-for-1 exchange for defects, and a buy-back commitment. Note: this is a parallel battery, not a backup; when the main battery is empty, the bike will not run even if the auxiliary battery has power."
//     },
//     "images": [
//       "https://evbattery.vn/wp-content/uploads/2025/07/PIN-Xe-May-Dien-Feliz-S-72V-45AH-LFP-Bo-Cop-Tien-Dung-01-247x247.jpg",
//       "https://evbattery.vn/wp-content/uploads/2025/07/PIN-Xe-May-Dien-Feliz-S-72V-45AH-LFP-Bo-Cop-Tien-Dung-02-247x247.jpg",
//       "https://evbattery.vn/wp-content/uploads/2025/07/PIN-Xe-May-Dien-Feliz-S-72V-45AH-LFP-Bo-Cop-Tien-Dung-03-247x247.jpg",
//       "https://evbattery.vn/wp-content/uploads/2025/07/PIN-Xe-May-Dien-Feliz-S-72V-45AH-LFP-Bo-Cop-Tien-Dung-04-247x247.jpg"
//     ],
//     "price": 7990000,
//     "sale": 0,
//     "stock": 20,
//     "date": Timestamp.now(),
//
//     "specifications": [
//       { "name": { "vi": "Dung lượng", "en": "Capacity" }, "value": { "vi": "45AH", "en": "45AH" } },
//       { "name": { "vi": "Điện áp danh định", "en": "Nominal Voltage" }, "value": { "vi": "70,4V (22s)", "en": "70.4V (22s)" } },
//       { "name": { "vi": "Điện áp sạc đầy", "en": "Full Charge Voltage" }, "value": { "vi": "84V", "en": "84V" } },
//       { "name": { "vi": "Quãng đường", "en": "Range" }, "value": { "vi": "90km - 100km / 1 lần sạc", "en": "90km - 100km / per charge" } },
//       { "name": { "vi": "Bảo hành", "en": "Warranty" }, "value": { "vi": "12 tháng", "en": "12 months" } },
//       { "name": { "vi": "BMS", "en": "BMS" }, "value": { "vi": "JK Bluetooth", "en": "JK Bluetooth" } },
//       { "name": { "vi": "Kháng nước", "en": "Water Resistance" }, "value": { "vi": "IP67", "en": "IP67" } },
//       { "name": { "vi": "Loại Cell", "en": "Cell Type" }, "value": { "vi": "Lithium-Lfp04", "en": "Lithium-Lfp04" } },
//       { "name": { "vi": "Dòng xả tối đa của khối pin", "en": "Max Discharge Current" }, "value": { "vi": "420A", "en": "420A" } },
//       { "name": { "vi": "Dòng sạc an toàn khuyến khích", "en": "Recommended Safe Charge Current" }, "value": { "vi": "15A", "en": "15A" } },
//       { "name": { "vi": "Thời gian sạc", "en": "Charging Time" }, "value": { "vi": "5 - 6 tiếng", "en": "5 - 6 hours" } },
//       { "name": { "vi": "Tuổi thọ", "en": "Lifecycle" }, "value": { "vi": "~2000 chu kỳ", "en": "~2000 cycles" } },
//       { "name": { "vi": "Trọng lượng", "en": "Weight" }, "value": { "vi": "~22 kg", "en": "~22 kg" } },
//       { "name": { "vi": "Chất liệu hộp", "en": "Case Material" }, "value": { "vi": "Inox 201 - 1 ly", "en": "Stainless steel 201 - 1mm" } }
//     ],
//
//     "notes": {
//       "vi": "*Với điều kiện tốc độ trung bình 40km/h và đi 1 người dưới 60kg.\n\n**Tự chứng nhận, chỉ nên đi xe vào vùng ngập nước trong trường hợp bất khả kháng.",
//       "en": "*Under the condition of an average speed of 40km/h and one rider under 60kg.\n\n**Self-certified, should only ride into flooded areas in unavoidable situations."
//     },
//
//     "ratingSummary": {
//       "average": 0,
//       "totalCount": 0,
//       "distribution": { "5": 0, "4": 0, "3": 0, "2": 0, "1": 0 }
//     }
//   });
//
//   print("✅ Thêm sản phẩm PIN FELIZ S 45AH thành công!");
// }
// import 'package:cloud_firestore/cloud_firestore.dart';
//
// Future<void> addProduct() async {
//   final productRef = FirebaseFirestore.instance.collection("Products").doc("pin_klara_a2_60v_95ah");
//
//   await productRef.set({
//     "name": {
//       "vi": "PIN Xe Máy Điện 60V 95AH NCM – Klara A2 2019 kèm sạc 10A",
//       "en": "Electric Motorcycle Battery 60V 95AH NCM – Klara A2 2019 with 10A Charger"
//     },
//     "description": {
//       "vi": "Pin xe máy điện 60V 95Ah NCM dành cho Klara A2 2019, đi kèm sạc 10A, giúp tăng dung lượng pin và tối ưu thời gian sạc đáng kể. Với công nghệ Lithium NCM tiên tiến, pin mang đến hiệu suất ổn định, quãng đường di chuyển dài hơn và tuổi thọ cao.",
//       "en": "The 60V 95Ah NCM electric motorcycle battery for the Klara A2 2019 comes with a 10A charger, helping to increase battery capacity and significantly optimize charging time. With advanced Lithium NCM technology, the battery delivers stable performance, longer travel distance, and high durability."
//     },
//     "images": [
//       "https://evbattery.vn/wp-content/uploads/2025/02/006-60V-95AH-NCM-Klara-A2-2019-1-247x247.jpg",
//       "https://evbattery.vn/wp-content/uploads/2025/02/006-60V-95AH-NCM-Klara-A2-2019-2-1-247x247.jpg",
//     ],
//     "price": 20000000,
//     "sale": 0,
//     "stock": 15,
//     "date": Timestamp.now(),
//
//     "specifications": [
//       { "name": { "vi": "Dung lượng", "en": "Capacity" }, "value": { "vi": "95AH", "en": "95AH" } },
//       { "name": { "vi": "Điện áp danh định", "en": "Nominal Voltage" }, "value": { "vi": "63V", "en": "63V" } },
//       { "name": { "vi": "Điện áp sạc đầy", "en": "Full Charge Voltage" }, "value": { "vi": "71.4V", "en": "71.4V" } },
//       { "name": { "vi": "Quãng đường", "en": "Range" }, "value": { "vi": "200 - 220km / 1 lần sạc", "en": "200 - 220km / per charge" } },
//       { "name": { "vi": "Bảo hành", "en": "Warranty" }, "value": { "vi": "24 tháng", "en": "24 months" } },
//       { "name": { "vi": "BMS", "en": "BMS" }, "value": { "vi": "JK Bluetooth", "en": "JK Bluetooth" } },
//       { "name": { "vi": "Kháng nước", "en": "Water Resistance" }, "value": { "vi": "IP67", "en": "IP67" } },
//       { "name": { "vi": "Loại Cell", "en": "Cell Type" }, "value": { "vi": "Lithium-Ion 3.7V (hình khối chữ nhật)", "en": "Lithium-Ion 3.7V (rectangular block)" } },
//       { "name": { "vi": "Thương hiệu", "en": "Brand" }, "value": { "vi": "CATL hoặc SVOLT", "en": "CATL or SVOLT" } },
//       { "name": { "vi": "Dòng xả tối đa của khối pin", "en": "Max Discharge Current" }, "value": { "vi": "300A", "en": "300A" } },
//       { "name": { "vi": "Dòng sạc an toàn khuyến khích", "en": "Recommended Safe Charge Current" }, "value": { "vi": "10A", "en": "10A" } },
//       { "name": { "vi": "Thời gian sạc", "en": "Charging Time" }, "value": { "vi": "7 - 8 tiếng", "en": "7 - 8 hours" } },
//       { "name": { "vi": "Tuổi thọ", "en": "Lifecycle" }, "value": { "vi": "~2000 chu kỳ", "en": "~2000 cycles" } },
//       { "name": { "vi": "Trọng lượng", "en": "Weight" }, "value": { "vi": "~33 kg", "en": "~33 kg" } },
//       { "name": { "vi": "Chất liệu hộp", "en": "Case Material" }, "value": { "vi": "Inox 304", "en": "Stainless steel 304" } }
//     ],
//
//     "notes": {
//       "vi": "*Với điều kiện tốc độ trung bình 40km/h và đi 1 người dưới 60kg.\n\n**Tự chứng nhận, chỉ nên đi xe vào vùng ngập nước trong trường hợp bất khả kháng.",
//       "en": "*Under the condition of an average speed of 40km/h and one rider under 60kg.\n\n**Self-certified, should only ride into flooded areas in unavoidable situations."
//     },
//
//     "ratingSummary": {
//       "average": 0,
//       "totalCount": 0,
//       "distribution": { "5": 0, "4": 0, "3": 0, "2": 0, "1": 0 }
//     }
//   });
//
//   print("✅ Thêm sản phẩm PIN KLARA A2 95AH thành công!");
// }
import 'package:cloud_firestore/cloud_firestore.dart';

Future<void> addProduct() async {
  final productRef = FirebaseFirestore.instance.collection("Products").doc("pin_klara_a2_60v_62ah");

  await productRef.set({
    "name": {
      "vi": "PIN Xe Máy Điện 60V 62AH NCM – Klara A2 2019 kèm sạc 8A",
      "en": "Electric Motorcycle Battery 60V 62AH NCM – Klara A2 2019 with 8A Charger"
    },
    "description": {
      "vi": "Pin xe máy điện 60V 62Ah NCM dành cho Klara A2 2019, đi kèm sạc 8A, giúp nâng cao dung lượng và tối ưu thời gian sạc. Công nghệ pin NCM cải thiện hiệu suất vận hành, cho quãng đường di chuyển dài hơn, ổn định và bền bỉ theo thời gian.",
      "en": "The 60V 62Ah NCM electric motorcycle battery for the Klara A2 2019, comes with an 8A charger, helping to improve capacity and optimize charging time. NCM battery technology enhances operational performance, providing a longer travel distance, stability, and durability over time."
    },
    "images": [
      "https://evbattery.vn/wp-content/uploads/2025/02/005-60V-62AH-NCM-Klara-A2-2019-1-247x247.jpg",
      "https://evbattery.vn/wp-content/uploads/2025/02/005-60V-62AH-NCM-Klara-A2-2019-2-1-247x247.jpg",
    ],
    "price": 15500000,
    "sale": 0,
    "stock": 18,
    "date": Timestamp.now(),

    "specifications": [
      { "name": { "vi": "Dung lượng", "en": "Capacity" }, "value": { "vi": "62AH", "en": "62AH" } },
      { "name": { "vi": "Điện áp danh định", "en": "Nominal Voltage" }, "value": { "vi": "63V", "en": "63V" } },
      { "name": { "vi": "Điện áp sạc đầy", "en": "Full Charge Voltage" }, "value": { "vi": "71.4V", "en": "71.4V" } },
      { "name": { "vi": "Quãng đường", "en": "Range" }, "value": { "vi": "140 - 170km / 1 lần sạc", "en": "140 - 170km / per charge" } },
      { "name": { "vi": "Bảo hành", "en": "Warranty" }, "value": { "vi": "24 tháng", "en": "24 months" } },
      { "name": { "vi": "BMS", "en": "BMS" }, "value": { "vi": "JK Bluetooth", "en": "JK Bluetooth" } },
      { "name": { "vi": "Kháng nước", "en": "Water Resistance" }, "value": { "vi": "IP67", "en": "IP67" } },
      { "name": { "vi": "Loại Cell", "en": "Cell Type" }, "value": { "vi": "Lithium-Ion 3.7V (hình khối chữ nhật)", "en": "Lithium-Ion 3.7V (rectangular block)" } },
      { "name": { "vi": "Dòng xả tối đa của khối pin", "en": "Max Discharge Current" }, "value": { "vi": "180A", "en": "180A" } },
      { "name": { "vi": "Dòng sạc an toàn khuyến khích", "en": "Recommended Safe Charge Current" }, "value": { "vi": "10A", "en": "10A" } },
      { "name": { "vi": "Thời gian sạc", "en": "Charging Time" }, "value": { "vi": "5 - 6 tiếng", "en": "5 - 6 hours" } },
      { "name": { "vi": "Tuổi thọ", "en": "Lifecycle" }, "value": { "vi": "~2000 chu kỳ", "en": "~2000 cycles" } },
      { "name": { "vi": "Trọng lượng", "en": "Weight" }, "value": { "vi": "~22 kg", "en": "~22 kg" } },
      { "name": { "vi": "Chất liệu hộp", "en": "Case Material" }, "value": { "vi": "Inox 304", "en": "Stainless steel 304" } }
    ],

    "notes": {
      "vi": "*Với điều kiện tốc độ trung bình 40km/h và đi 1 người dưới 60kg.\n\n**Tự chứng nhận, chỉ nên đi xe vào vùng ngập nước trong trường hợp bất khả kháng.",
      "en": "*Under the condition of an average speed of 40km/h and one rider under 60kg.\n\n**Self-certified, should only ride into flooded areas in unavoidable situations."
    },

    "ratingSummary": {
      "average": 0,
      "totalCount": 0,
      "distribution": { "5": 0, "4": 0, "3": 0, "2": 0, "1": 0 }
    }
  });

  print("✅ Thêm sản phẩm PIN KLARA A2 62AH thành công!");
}


