// features/requests/models/request_model.dart


// // // // // class RequestModel {
// // // // //   final String id;
// // // // //   final String serviceCategoryId;
// // // // //   final String userLocationId;
// // // // //   final String problemDescription;
// // // // //   final String requestedDateTime;
// // // // //   final String photoUrl;
// // // // //   final String paymentMethod;
// // // // //   final double price;
// // // // //   final String status;
// // // // //   final String paymentStatus;

// // // // //   RequestModel({
// // // // //     required this.id,
// // // // //     required this.serviceCategoryId,
// // // // //     required this.userLocationId,
// // // // //     required this.problemDescription,
// // // // //     required this.requestedDateTime,
// // // // //     required this.photoUrl,
// // // // //     required this.paymentMethod,
// // // // //     required this.price,
// // // // //     required this.status,
// // // // //     required this.paymentStatus,
// // // // //   });

// // // // //   factory RequestModel.fromJson(Map<String, dynamic> json) {
// // // // //     return RequestModel(
// // // // //       id: json["_id"] ?? "",

// // // // //       serviceCategoryId: json["serviceCategoryId"] is Map
// // // // //           ? json["serviceCategoryId"]["_id"] ?? ""
// // // // //           : json["serviceCategoryId"],

// // // // //       userLocationId: json["userLocationId"] is Map
// // // // //           ? json["userLocationId"]["_id"] ?? ""
// // // // //           : json["userLocationId"],

// // // // //       problemDescription: json["problemDescription"] ?? "",
// // // // //       requestedDateTime: json["requestedDateTime"] ?? "",
// // // // //       photoUrl: json["photoUrl"] ?? "",
// // // // //       paymentMethod: json["paymentMethod"] ?? "",
// // // // //       price: (json["price"] as num).toDouble(),
// // // // //       status: json["status"] ?? "",
// // // // //       paymentStatus: json["paymentStatus"] ?? "UNPAID",
// // // // //     );
// // // // //   }
// // // // // }
// // // // class RequestModel {
// // // //   final String id;
// // // //   final String serviceCategoryId;
// // // //   final String userLocationId;
// // // //   final String problemDescription;
// // // //   final String requestedDateTime;
// // // //   final String photoUrl;
// // // //   final String paymentMethod;
// // // //   final double price;
// // // //   final String status;
// // // //   final String paymentStatus;
// // // //   final double finalAmount;
// // // //   final double walletHoldAmount;

// // // //   RequestModel({
// // // //     required this.id,
// // // //     required this.serviceCategoryId,
// // // //     required this.userLocationId,
// // // //     required this.problemDescription,
// // // //     required this.requestedDateTime,
// // // //     required this.photoUrl,
// // // //     required this.paymentMethod,
// // // //     required this.price,
// // // //     required this.status,
// // // //     required this.paymentStatus,
// // // //     required this.finalAmount,
// // // //     required this.walletHoldAmount,
// // // //   });

// // // //   factory RequestModel.fromJson(Map<String, dynamic> json) {
// // // //     return RequestModel(
// // // //       id: json["_id"] ?? "",
// // // //       serviceCategoryId:
// // // //           json["serviceCategoryId"] is Map ? json["serviceCategoryId"]["_id"] : json["serviceCategoryId"],
// // // //       userLocationId:
// // // //           json["userLocationId"] is Map ? json["userLocationId"]["_id"] : json["userLocationId"],
// // // //       problemDescription: json["problemDescription"] ?? "",
// // // //       requestedDateTime: json["requestedDateTime"] ?? "",
// // // //       photoUrl: json["photoUrl"] ?? "",
// // // //       paymentMethod: json["paymentMethod"] ?? "",
// // // //       price: (json["price"] ?? 0).toDouble(),
// // // //       status: json["status"] ?? "",
// // // //       paymentStatus: json["paymentStatus"] ?? "",
// // // //       finalAmount: (json["finalAmount"] ?? 0).toDouble(),
// // // //       walletHoldAmount: (json["walletHoldAmount"] ?? 0).toDouble(),
// // // //     );
// // // //   }
// // // // }
// // // class RequestModel {
// // //   final String id;
// // //   final String serviceCategoryId;
// // //   final String userLocationId;
// // //   final String problemDescription;
// // //   final String requestedDateTime;
// // //   final String photoUrl;
// // //   final String paymentMethod;
// // //   final double price;
// // //   final String status;
// // //   final String paymentStatus;
// // //   final double finalAmount;
// // //   final double walletHoldAmount;

// // //   RequestModel({
// // //     required this.id,
// // //     required this.serviceCategoryId,
// // //     required this.userLocationId,
// // //     required this.problemDescription,
// // //     required this.requestedDateTime,
// // //     required this.photoUrl,
// // //     required this.paymentMethod,
// // //     required this.price,
// // //     required this.status,
// // //     required this.paymentStatus,
// // //     required this.finalAmount,
// // //     required this.walletHoldAmount,
// // //   });

// // //   factory RequestModel.fromJson(Map<String, dynamic> json) {
// // //     return RequestModel(
// // //       id: json["_id"] ?? "",
// // //       serviceCategoryId: json["serviceCategoryId"] is Map
// // //           ? json["serviceCategoryId"]["_id"]
// // //           : json["serviceCategoryId"],
// // //       userLocationId: json["userLocationId"] is Map
// // //           ? json["userLocationId"]["_id"]
// // //           : json["userLocationId"],
// // //       problemDescription: json["problemDescription"] ?? "",
// // //       requestedDateTime: json["requestedDateTime"] ?? "",
// // //       photoUrl: json["photoUrl"] ?? "",
// // //       paymentMethod: json["paymentMethod"] ?? "",
// // //       price: (json["price"] ?? 0).toDouble(),
// // //       status: json["status"] ?? "",
// // //       paymentStatus: json["paymentStatus"] ?? "",
// // //       finalAmount: (json["finalAmount"] ?? 0).toDouble(),
// // //       walletHoldAmount: (json["walletHoldAmount"] ?? 0).toDouble(),
// // //     );
// // //   }
// // // }
// // class RequestModel {
// //   final String id;
// //   final String serviceCategoryId;
// //   final String userLocationId;
// //   final String problemDescription;
// //   final String requestedDateTime;
// //   final String photoUrl;
// //   final String paymentMethod;
// //   final double price;
// //   final String status;
// //   final String paymentStatus;
// //   final double finalAmount;
// //   final double walletHoldAmount;
// //   final bool isRated;        // ⭐ NEW
// //   final int ratingScore;     // ⭐ NEW

// //   RequestModel({
// //     required this.id,
// //     required this.serviceCategoryId,
// //     required this.userLocationId,
// //     required this.problemDescription,
// //     required this.requestedDateTime,
// //     required this.photoUrl,
// //     required this.paymentMethod,
// //     required this.price,
// //     required this.status,
// //     required this.paymentStatus,
// //     required this.finalAmount,
// //     required this.walletHoldAmount,
// //     required this.isRated,
// //     required this.ratingScore,
// //   });

// //   factory RequestModel.fromJson(Map<String, dynamic> json) {
// //     return RequestModel(
// //       id: json["_id"] ?? "",
// //       serviceCategoryId: json["serviceCategoryId"] is Map
// //           ? json["serviceCategoryId"]["_id"]
// //           : json["serviceCategoryId"],
// //       userLocationId: json["userLocationId"] is Map
// //           ? json["userLocationId"]["_id"]
// //           : json["userLocationId"],
// //       problemDescription: json["problemDescription"] ?? "",
// //       requestedDateTime: json["requestedDateTime"] ?? "",
// //       photoUrl: json["photoUrl"] ?? "",
// //       paymentMethod: json["paymentMethod"] ?? "",
// //       price: (json["price"] ?? 0).toDouble(),
// //       status: json["status"] ?? "",
// //       paymentStatus: json["paymentStatus"] ?? "",
// //       finalAmount: (json["finalAmount"] ?? 0).toDouble(),
// //       walletHoldAmount: (json["walletHoldAmount"] ?? 0).toDouble(),

// //       isRated: json["isRated"] ?? false,        // ⭐ NEW
// //       ratingScore: json["ratingScore"] ?? 0,    // ⭐ NEW
// //     );
// //   }
// // }
// // features/requests/models/request_model.dart

// class RequestModel {
//   final String id;
//   final String serviceCategoryId;
//   final String userLocationId;
//   final String problemDescription;
//   final String requestedDateTime;
//   final String photoUrl;
//   final String paymentMethod;
//   final double price;
//   final String status;
//   final String paymentStatus;
//   final double finalAmount;
//   final double walletHoldAmount;

//   final bool isRated;     
//   final int ratingScore;

//   RequestModel({
//     required this.id,
//     required this.serviceCategoryId,
//     required this.userLocationId,
//     required this.problemDescription,
//     required this.requestedDateTime,
//     required this.photoUrl,
//     required this.paymentMethod,
//     required this.price,
//     required this.status,
//     required this.paymentStatus,
//     required this.finalAmount,
//     required this.walletHoldAmount,
//     required this.isRated,
//     required this.ratingScore,
//   });

//   factory RequestModel.fromJson(Map<String, dynamic> json) {
//     return RequestModel(
//       id: json["_id"] ?? "",
//       serviceCategoryId: json["serviceCategoryId"] is Map
//           ? json["serviceCategoryId"]["_id"]
//           : json["serviceCategoryId"],
//       userLocationId: json["userLocationId"] is Map
//           ? json["userLocationId"]["_id"]
//           : json["userLocationId"],
//       problemDescription: json["problemDescription"] ?? "",
//       requestedDateTime: json["requestedDateTime"] ?? "",
//       photoUrl: json["photoUrl"] ?? "",
//       paymentMethod: json["paymentMethod"] ?? "",
//       price: (json["price"] ?? 0).toDouble(),
//       status: json["status"] ?? "",
//       paymentStatus: json["paymentStatus"] ?? "",
//       finalAmount: (json["finalAmount"] ?? 0).toDouble(),
//       walletHoldAmount: (json["walletHoldAmount"] ?? 0).toDouble(),

//       isRated: json["isRated"] ?? false,
//       ratingScore: json["ratingScore"] ?? 0,
//     );
//   }
// }
class RequestModel {
  final String id;
  final String serviceCategoryId;
  final String userLocationId;
  final String problemDescription;
  final String requestedDateTime;
  final String photoUrl;
  final String paymentMethod;
  final double price;
  final String status;
  final String paymentStatus;
  final double finalAmount;
  final double walletHoldAmount;
  final bool isRated;
  final int ratingScore;

  RequestModel({
    required this.id,
    required this.serviceCategoryId,
    required this.userLocationId,
    required this.problemDescription,
    required this.requestedDateTime,
    required this.photoUrl,
    required this.paymentMethod,
    required this.price,
    required this.status,
    required this.paymentStatus,
    required this.finalAmount,
    required this.walletHoldAmount,
    required this.isRated,
    required this.ratingScore,
  });

  factory RequestModel.fromJson(Map<String, dynamic> json) {
    return RequestModel(
      id: json["_id"] ?? "",
      serviceCategoryId: json["serviceCategoryId"] is Map
          ? json["serviceCategoryId"]["_id"]
          : json["serviceCategoryId"],
      userLocationId: json["userLocationId"] is Map
          ? json["userLocationId"]["_id"]
          : json["userLocationId"],
      problemDescription: json["problemDescription"] ?? "",
      requestedDateTime: json["requestedDateTime"] ?? "",
      photoUrl: json["photoUrl"] ?? "",
      paymentMethod: json["paymentMethod"] ?? "",
      price: (json["price"] ?? 0).toDouble(),
      status: json["status"] ?? "",
      paymentStatus: json["paymentStatus"] ?? "",
      finalAmount: (json["finalAmount"] ?? 0).toDouble(),
      walletHoldAmount: (json["walletHoldAmount"] ?? 0).toDouble(),
      isRated: json["isRated"] ?? false,
      ratingScore: json["ratingScore"] ?? 0,
    );
  }
}
