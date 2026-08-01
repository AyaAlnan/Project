// features/provider/presentation/provider_profile_page.dart

// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// import '../logic/provider_cubit.dart';
// import '../logic/provider_state.dart';
// import '../data/provider_model.dart';

// class ProviderProfilePage extends StatefulWidget {
//   const ProviderProfilePage({super.key});

//   @override
//   State<ProviderProfilePage> createState() => _ProviderProfilePageState();
// }

// class _ProviderProfilePageState extends State<ProviderProfilePage> {
//   String firstName = "";
//   String lastName = "";
//   String email = "";

//   @override
//   void initState() {
//     super.initState();
//     _loadLoginInfo();
//     context.read<ProviderCubit>().loadMyProfile();
//   }

//   Future<void> _loadLoginInfo() async {
//     final prefs = await SharedPreferences.getInstance();
//     setState(() {
//       firstName = prefs.getString("firstName") ?? "";
//       lastName = prefs.getString("lastName") ?? "";
//       email = prefs.getString("email") ?? "";
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xffF5F7FB),
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0.4,
//         title: const Text("Profile"),
//       ),
//       body: BlocBuilder<ProviderCubit, ProviderState>(
//         builder: (context, state) {
//           if (state is ProviderLoading) {
//             return const Center(child: CircularProgressIndicator());
//           }

//           if (state is ProviderError) {
//             return Center(child: Text(state.message));
//           }

//           if (state is ProviderSuccess) {
//             final ProviderModel p = state.provider;

//             return SingleChildScrollView(
//               padding: EdgeInsets.all(20.w),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [

//                   /// -------- HEADER --------
//                   Container(
//                     padding: EdgeInsets.all(20.w),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(18.r),
//                     ),
//                     child: Row(
//                       children: [
//                         CircleAvatar(
//                           radius: 38.r,
//                           backgroundColor: Colors.blue,
//                           child: Text(
//                             firstName.isNotEmpty
//                                 ? "${firstName[0]}${lastName[0]}"
//                                 : "P",
//                             style: TextStyle(
//                               fontSize: 22.sp,
//                               color: Colors.white,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         ),
//                         SizedBox(width: 16.w),
//                         Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               "$firstName $lastName",
//                               style: TextStyle(
//                                 fontSize: 18.sp,
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//                             SizedBox(height: 6.h),
//                             Text(
//                               email,
//                               style: TextStyle(
//                                 fontSize: 14.sp,
//                                 color: Colors.grey.shade700,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),

//                   SizedBox(height: 30.h),

//                   _section("Service Information"),
//                   _infoCard(Icons.work_outline, "Category",
//                       p.categoryName ?? "-"),
//                   _infoCard(Icons.attach_money, "Base Price",
//                       p.basePrice != null ? "\$${p.basePrice}" : "-"),

//                   SizedBox(height: 20.h),

//                   _section("Location"),
//                   _infoCard(Icons.location_on, "Address", p.addressLine),
//                   _infoCard(Icons.social_distance, "Service Radius",
//                       "${p.serviceRadiusKm ?? 0} km"),

//                   SizedBox(height: 20.h),

//                   _section("Experience"),
//                   _infoCard(Icons.star_outline, "Years of Experience",
//                       "${p.experienceYears} years"),
//                   _infoCard(Icons.check_circle_outline, "Completed Jobs",
//                       p.reviewsCount.toString()),
//                   _infoCard(Icons.trending_up, "Rating",
//                       p.rating.toString()),
//                 ],
//               ),
//             );
//           }

//           return const SizedBox();
//         },
//       ),
//     );
//   }

//   // ---------------- UI HELPERS ----------------

//   Widget _section(String title) {
//     return Padding(
//       padding: EdgeInsets.only(bottom: 10.h),
//       child: Text(
//         title,
//         style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w700),
//       ),
//     );
//   }

//   Widget _infoCard(IconData icon, String title, String value) {
//     return Container(
//       margin: EdgeInsets.only(bottom: 12.h),
//       padding: EdgeInsets.all(16.w),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(14.r),
//       ),
//       child: Row(
//         children: [
//           Icon(icon, color: Colors.blue),
//           SizedBox(width: 14.w),
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(title,
//                   style: TextStyle(
//                       fontSize: 13.sp,
//                       color: Colors.grey.shade600)),
//               SizedBox(height: 4.h),
//               Text(value,
//                   style: TextStyle(
//                       fontSize: 15.sp,
//                       fontWeight: FontWeight.w600)),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
// features/provider/presentation/provider_profile_page.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../logic/provider_cubit.dart';
import '../logic/provider_state.dart';
import '../data/provider_model.dart';

class ProviderProfilePage extends StatefulWidget {
  const ProviderProfilePage({super.key});

  @override
  State<ProviderProfilePage> createState() => _ProviderProfilePageState();
}

class _ProviderProfilePageState extends State<ProviderProfilePage> {
  String firstName = "";
  String lastName = "";
  String email = "";

  @override
  void initState() {
    super.initState();
    _loadLoginInfo();
    context.read<ProviderCubit>().loadMyProfile();
  }

  Future<void> _loadLoginInfo() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      firstName = prefs.getString("firstName") ?? "";
      lastName = prefs.getString("lastName") ?? "";
      email = prefs.getString("email") ?? "";
    });
  }

  /// 🔴 LOGOUT
  Future<void> _logout(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();

    Navigator.pushNamedAndRemoveUntil(
      context,
      "/login",
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.4,
        centerTitle: true,
        title: const Text("Profile"),
      ),

      body: BlocBuilder<ProviderCubit, ProviderState>(
        builder: (context, state) {
          if (state is ProviderLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is ProviderError) {
            return Center(child: Text(state.message));
          }

          if (state is ProviderSuccess) {
            final ProviderModel p = state.provider;

            return SingleChildScrollView(
              padding: EdgeInsets.all(20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  /// -------- HEADER --------
                  Container(
                    padding: EdgeInsets.all(20.w),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18.r),
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 38.r,
                          backgroundColor: Colors.blue,
                          child: Text(
                            firstName.isNotEmpty
                                ? "${firstName[0]}${lastName.isNotEmpty ? lastName[0] : ''}"
                                : "P",
                            style: TextStyle(
                              fontSize: 22.sp,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        SizedBox(width: 16.w),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "$firstName $lastName",
                              style: TextStyle(
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: 6.h),
                            Text(
                              email,
                              style: TextStyle(
                                fontSize: 14.sp,
                                color: Colors.grey.shade700,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 30.h),

                  _section("Service Information"),
                  _infoCard(Icons.work_outline, "Category",
                      p.categoryName ?? "-"),
                  _infoCard(Icons.attach_money, "Base Price",
                      p.basePrice != null ? "\$${p.basePrice}" : "-"),

                  SizedBox(height: 20.h),

                  _section("Location"),
                  _infoCard(Icons.location_on, "Address", p.addressLine),
                  _infoCard(Icons.social_distance, "Service Radius",
                      "${p.serviceRadiusKm ?? 0} km"),

                  SizedBox(height: 20.h),

                  _section("Experience"),
                  _infoCard(Icons.star_outline, "Years of Experience",
                      "${p.experienceYears} years"),
                  _infoCard(Icons.check_circle_outline, "Completed Jobs",
                      p.reviewsCount.toString()),
                  _infoCard(Icons.trending_up, "Rating",
                      p.rating.toString()),

                  SizedBox(height: 35.h),

                  /// 🔴 LOGOUT BUTTON (مثل user)
                  SizedBox(
                    width: double.infinity,
                    height: 52.h,
                    child: ElevatedButton(
                      onPressed: () => _logout(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.redAccent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16.r),
                        ),
                      ),
                      child: Text(
                        "Log Out",
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 20.h),
                ],
              ),
            );
          }

          return const SizedBox();
        },
      ),
    );
  }

  // ---------------- UI HELPERS ----------------

  Widget _section(String title) {
    return Padding(
      padding: EdgeInsets.only(bottom: 10.h),
      child: Text(
        title,
        style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w700),
      ),
    );
  }

  Widget _infoCard(IconData icon, String title, String value) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.blue),
          SizedBox(width: 14.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 13.sp,
                  color: Colors.grey.shade600,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                value,
                style: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
