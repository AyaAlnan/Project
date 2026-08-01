// features/home/presentation/ProfilePage.dart


import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/location/logic/location_cubit.dart';
import 'package:flutter_application_1/features/location/logic/location_state.dart';
import 'package:flutter_application_1/features/location/presentation/locations_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String firstName = "";
  String lastName = "";
  String email = "";

  @override
  void initState() {
    super.initState();
    _loadUserData();

    Future.microtask(() {
      context.read<LocationCubit>().loadLocations();
    });
  }

  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      firstName = prefs.getString("firstName") ?? "";
      lastName = prefs.getString("lastName") ?? "";
      email = prefs.getString("email") ?? "";
    });
  }

  Future<void> _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    Navigator.pushReplacementNamed(context, "/login");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.4,
        title: Text(
          "Profile",
          style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.w600),
        ),
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 25.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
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
                          ? "${firstName[0]}${lastName[0]}"
                          : "U",
                      style: TextStyle(
                          fontSize: 22.sp,
                          color: Colors.white,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("$firstName $lastName",
                          style: TextStyle(
                              fontSize: 18.sp, fontWeight: FontWeight.w600)),
                      SizedBox(height: 6.h),
                      Text(email,
                          style: TextStyle(
                              fontSize: 14.sp, color: Colors.grey.shade700)),
                    ],
                  )
                ],
              ),
            ),

            SizedBox(height: 30.h),

            Text("My Address",
                style:
                    TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600)),
            SizedBox(height: 10.h),

            BlocBuilder<LocationCubit, LocationState>(
              builder: (context, state) {
                String txt = "No address added";

                if (state is LocationsLoaded && state.locations.isNotEmpty) {
                  final d = state.locations.where((e) => e.isDefault).toList();
                  txt = d.isNotEmpty
                      ? d.first.locationName
                      : state.locations.first.locationName;
                }

                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const LocationsPage()));
                  },
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(18.w),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.location_on,
                            color: Colors.blue, size: 26.sp),
                        SizedBox(width: 14.w),
                        Expanded(
                          child: Text(txt,
                              style: TextStyle(
                                  fontSize: 14.sp, color: Colors.black87)),
                        ),
                        Icon(Icons.chevron_right,
                            color: Colors.grey.shade600, size: 24.sp),
                      ],
                    ),
                  ),
                );
              },
            ),

            SizedBox(height: 40.h),

            GestureDetector(
              onTap: _logout,
              child: Container(
                alignment: Alignment.center,
                padding: EdgeInsets.symmetric(vertical: 16.h),
                decoration: BoxDecoration(
                  color: const Color(0xffffefef),
                  borderRadius: BorderRadius.circular(14.r),
                ),
                child: Text("Logout",
                    style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.red)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


