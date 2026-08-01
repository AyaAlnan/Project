// features/home/presentation/home_user_page.dart


import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/categories/data/category_model.dart';
import 'package:flutter_application_1/features/home/logic/home_cubit.dart';

import 'package:flutter_application_1/features/home/presentation/provider_profile_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// 🔥 خريطة الأيقونات القادمة من الـ Backend
final Map<String, IconData> categoryIcons = {
  "icon-electrician": Icons.electrical_services,
  "icon-plumber": Icons.plumbing,
  "icon-cleaner": Icons.cleaning_services,
  "icon-carpenter": Icons.handyman,
  "icon-hvac": Icons.ac_unit,
  "icon-appliance-repair": Icons.build,
};

class HomeUserScreen extends StatefulWidget {
  const HomeUserScreen({super.key});

  @override
  State<HomeUserScreen> createState() => _HomeUserScreenState();
}

class _HomeUserScreenState extends State<HomeUserScreen> {
  String userName = "";

  @override
  void initState() {
    super.initState();
    _loadUserName();

    /// تحميل الكاتيجوري + البروفايدرز
    context.read<HomeCubit>().loadHomeData();
  }

  Future<void> _loadUserName() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      userName =
          "${prefs.getString("firstName") ?? ""} ${prefs.getString("lastName") ?? ""}";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),

      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          if (state is HomeLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is HomeError) {
            return Center(
              child: Text(
                state.message,
                style: const TextStyle(color: Colors.red),
              ),
            );
          }

          if (state is HomeLoaded) {
            final categories = state.categories;
            final providers = state.providers;

            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // _header(),
                  SizedBox(height: 25.h),
                  _categoriesSection(categories),
                  SizedBox(height: 25.h),
                  _providersSection(providers),
                ],
              ),
            );
          }

          return const SizedBox();
        },
      ),
    );
  }

  // ---------------- HEADER ----------------
  // Widget _header() {
  //   return Padding(
  //     padding: EdgeInsets.only(top: 20.h),
  //     child: Text(
  //       userName.isEmpty ? "Welcome" : userName,
  //       style: TextStyle(
  //         // fontSize: 22.sp,
  //         fontWeight: FontWeight.w700,
  //         color: const Color(0xFF1F1F1F),
  //       ),
  //     ),
  //   );
  // }

  // ---------------- CATEGORIES ----------------
  Widget _categoriesSection(List<CategoryModel> categories) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Categories",
          style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 12.h),

        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: categories.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            childAspectRatio: 0.9,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemBuilder: (_, i) {
            final c = categories[i];

            return GestureDetector(
              onTap: () {
                context.read<HomeCubit>().filterByCategory(c.id);
              },
              onDoubleTap: () {
                context.read<HomeCubit>().resetProviders();
              },
              child: Container(
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18.r),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 4,
                        offset: Offset(0, 3))
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      categoryIcons[c.icon] ?? Icons.category,
                      size: 32,
                      color: Colors.blue,
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      c.name,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  // ---------------- PROVIDERS ----------------
  Widget _providersSection(List providers) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "All Providers",
          style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 12.h),

        providers.isEmpty
            ? const Text(
                "No providers found.",
                style: TextStyle(color: Colors.grey),
              )
            : Column(
                children:
                    providers.map<Widget>((p) => _providerCard(p)).toList(),
              )
      ],
    );
  }

  Widget _providerCard(p) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ProviderProfileScreen(provider: p),
          ),
        );
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 14.h),
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18.r),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 5,
                offset: const Offset(0, 3))
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 26.r,
              backgroundColor: Colors.blue,
              child: Text(
                "${p.firstName[0]}${p.lastName[0]}".toUpperCase(),
                style: const TextStyle(color: Colors.white),
              ),
            ),
            SizedBox(width: 14.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${p.firstName} ${p.lastName}",
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  p.categoryName,
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
            const Spacer(),
            Row(
              children: [
                const Icon(Icons.star, color: Colors.amber, size: 18),
                SizedBox(width: 4.w),
                Text(
                  p.rating.toString(),
                  style:
                      TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
