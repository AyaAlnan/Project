// features/splash/presentation/splash_screen.dart
// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class SplashScreen extends StatefulWidget {
//   const SplashScreen({super.key});

//   @override
//   State<SplashScreen> createState() => _SplashScreenState();
// }

// class _SplashScreenState extends State<SplashScreen> {
//   @override
//   void initState() {
//     super.initState();
//     _navigateNext();
//   }

//   Future<void> _navigateNext() async {
//     await Future.delayed(const Duration(seconds: 5)); // ⏱️ 5 ثواني

//     final prefs = await SharedPreferences.getInstance();
//     final token = prefs.getString("token");
//     final role = prefs.getString("role"); // user / provider

//     if (token == null || token.isEmpty) {
//       Navigator.pushReplacementNamed(context, "/login");
//     } else {
//       if (role == "provider") {
//         Navigator.pushReplacementNamed(context, "/home_provider");
//       } else {
//         Navigator.pushReplacementNamed(context, "/home_user");
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xffF5F7FB),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             /// LOGO
//             Container(
//               height: 100.h,
//               width: 100.h,
//               decoration: BoxDecoration(
//                 color: Colors.blue,
//                 borderRadius: BorderRadius.circular(30.r),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.blue.withOpacity(0.35),
//                     blurRadius: 25,
//                     offset: const Offset(0, 12),
//                   )
//                 ],
//               ),
//               child: Icon(
//                 Icons.home_repair_service,
//                 size: 52.sp,
//                 color: Colors.white,
//               ),
//             ),

//             SizedBox(height: 26.h),

//             /// APP NAME
//             Text(
//               "Service App",
//               style: TextStyle(
//                 fontSize: 30.sp,
//                 fontWeight: FontWeight.w700,
//                 color: Colors.black87,
//               ),
//             ),

//             SizedBox(height: 8.h),

//             Text(
//               "Smart services at your door",
//               style: TextStyle(
//                 fontSize: 14.sp,
//                 color: Colors.grey.shade600,
//               ),
//             ),

//             SizedBox(height: 45.h),

//             const CircularProgressIndicator(
//               color: Colors.blue,
//               strokeWidth: 3,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _goToLogin();
  }

  void _goToLogin() {
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(context, "/login");
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 100.h,
              width: 100.h,
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(30.r),
              ),
              child: Icon(
                Icons.home_repair_service,
                size: 50.sp,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 24.h),
            Text(
              "Service App",
              style: TextStyle(
                fontSize: 26.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10.h),
            const CircularProgressIndicator(color: Colors.blue),
          ],
        ),
      ),
    );
  }
}
