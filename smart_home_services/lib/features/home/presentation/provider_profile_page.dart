// features/home/presentation/provider_profile_page.dart

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_application_1/features/requests/presentation/create_request_page.dart';
import '../models/ProviderDetailsModel.dart';

class ProviderProfileScreen extends StatelessWidget {
  final ProviderDetailsModel provider;

  const ProviderProfileScreen({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.3,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: Text(
          "Provider Profile",
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
      ),

      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 15.h),
        children: [
          SizedBox(height: 10.h),

          Center(
            child: Column(
              children: [
                CircleAvatar(
                  radius: 45.r,
                  backgroundColor: Colors.blueAccent,
                  child: Text(
                    provider.firstName[0].toUpperCase(),
                    style: TextStyle(
                      fontSize: 30.sp,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(height: 14.h),

                Text(
                  "${provider.firstName} ${provider.lastName}",
                  style: TextStyle(
                    fontSize: 22.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),

                SizedBox(height: 6.h),
                Text(
                  provider.categoryName,
                  style: TextStyle(
                    fontSize: 15.sp,
                    color: Colors.grey[700],
                    fontWeight: FontWeight.w500,
                  ),
                ),

                SizedBox(height: 12.h),
                _ratingStars(provider.rating),

                SizedBox(height: 4.h),
                Text(
                  "${provider.rating} (${provider.reviewsCount} reviews)",
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 30.h),

          _sectionCard(title: "Service Price", value: "\$${provider.basePrice}"),
          _sectionCard(title: "About", value: provider.bio),
          _sectionCard(title: "Experience", value: "${provider.experienceYears} years"),
          _sectionCard(title: "Service Radius", value: "${provider.serviceRadiusKm} km"),
          _sectionCard(title: "Address", value: provider.addressLine),

          SizedBox(height: 30.h),
        ],
      ),

      bottomNavigationBar: Container(
        padding: EdgeInsets.all(16.w),
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 5,
              offset: Offset(0, -2),
            )
          ],
        ),
        child: SizedBox(
          height: 50.h,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blueAccent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14.r),
              ),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CreateRequestPage(
                    categoryId: provider.categoryId, // ← المهم
                    categoryName: provider.categoryName,
                    providerId: provider.id,
                    price: provider.basePrice.toDouble(),
                  ),
                ),
              );
            },
            child: Text(
              "Request Now",
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _sectionCard({required String title, required String value}) {
    return Container(
      margin: EdgeInsets.only(bottom: 18.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 6,
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: 6.h),
          Text(
            value,
            style: TextStyle(
              fontSize: 14.5.sp,
              color: Colors.grey[800],
            ),
          ),
        ],
      ),
    );
  }

  Widget _ratingStars(double rating) {
    int fullStars = rating.floor();
    bool halfStar = (rating - fullStars) >= 0.5;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (int i = 0; i < fullStars; i++)
          const Icon(Icons.star, color: Colors.amber, size: 22),
        if (halfStar)
          const Icon(Icons.star_half, color: Colors.amber, size: 22),
        for (int i = 0; i < (5 - fullStars - (halfStar ? 1 : 0)); i++)
          const Icon(Icons.star_border, color: Colors.amber, size: 22),
      ],
    );
  }
}
