// features/requests/data/ProviderRequestsRepo.dart


// // import 'package:flutter_application_1/core/api_services.dart';
// // import 'package:flutter_application_1/features/requests/models/request_model.dart';

// // class ProviderRequestsRepository {
// //   final ApiService api = ApiService();

// //   /// جلب كل طلبات المزود
// //   Future<List<RequestModel>> getProviderRequests() async {
// //     final res = await api.get("/api/providers/requests");
// //     return (res as List).map((e) => RequestModel.fromJson(e)).toList();
// //   }

// //   /// قبول الطلب
// //   Future<RequestModel> acceptRequest(String id) async {
// //     final res = await api.patch("/api/providers/requests/$id/accept");
// //     return RequestModel.fromJson(res);
// //   }

// //   /// رفض الطلب
// //   Future<RequestModel> rejectRequest(String id) async {
// //     final res = await api.patch("/api/providers/requests/$id/reject");
// //     return RequestModel.fromJson(res);
// //   }

// //   /// بدء العمل
// //   Future<RequestModel> startRequest(String id) async {
// //     final res = await api.patch("/api/providers/requests/$id/status", {
// //       "status": "IN_PROGRESS",
// //     });
// //     return RequestModel.fromJson(res);
// //   }

// //   /// إنهاء العمل
// //   Future<RequestModel> completeRequest(String id) async {
// //     final res = await api.post("/api/providers/requests/$id/complete", {});
// //     return RequestModel.fromJson(res);
// //   }
// // }
// import 'package:flutter_application_1/core/api_services.dart';
// import 'package:flutter_application_1/features/requests/models/request_model.dart';

// class ProviderRequestsRepository {
//   final ApiService api = ApiService();

//   Future<List<RequestModel>> getProviderRequests() async {
//     final res = await api.get("/api/providers/requests");
//     return (res as List).map((e) => RequestModel.fromJson(e)).toList();
//   }

//   Future<RequestModel> acceptRequest(String id) async {
//     final res = await api.patch("/api/providers/requests/$id/accept");
//     return RequestModel.fromJson(res);
//   }

//   Future<RequestModel> rejectRequest(String id) async {
//     final res = await api.patch("/api/providers/requests/$id/reject");
//     return RequestModel.fromJson(res);
//   }

//   Future<RequestModel> startRequest(String id) async {
//     final res = await api.patch("/api/providers/requests/$id/status", {
//       "status": "IN_PROGRESS",
//     });
//     return RequestModel.fromJson(res);
//   }

//   Future<RequestModel> completeRequest(String id, double amount) async {
//     final res = await api.patch("/api/providers/requests/$id/complete", {
//       "amount": amount,
//     });
//     return RequestModel.fromJson(res);
//   }
// }


import 'package:flutter_application_1/core/api_services.dart';
import 'package:flutter_application_1/features/requests/models/request_model.dart';

class ProviderRequestsRepository {
  final ApiService api = ApiService();

  Future<List<RequestModel>> getProviderRequests() async {
    final res = await api.get("/api/providers/requests");
    return (res as List).map((e) => RequestModel.fromJson(e)).toList();
  }

  Future<RequestModel> acceptRequest(String id) async {
    final res = await api.patch("/api/providers/requests/$id/accept");
    return RequestModel.fromJson(res);
  }

  Future<RequestModel> rejectRequest(String id) async {
    final res = await api.patch("/api/providers/requests/$id/reject");
    return RequestModel.fromJson(res);
  }

  Future<RequestModel> startRequest(String id) async {
    final res = await api.patch("/api/providers/requests/$id/status", {
      "status": "IN_PROGRESS",
    });
    return RequestModel.fromJson(res);
  }

  Future<RequestModel> completeRequest(String id, double amount) async {
    final res = await api.patch("/api/providers/requests/$id/complete", {
      "amount": amount,
    });
    return RequestModel.fromJson(res);
  }
}