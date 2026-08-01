// features/provider/presentation/select_category_screen.dart


import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../categories/data/category_repository.dart';
import '../../categories/data/category_model.dart';

class SelectCategoryScreen extends StatefulWidget {
  const SelectCategoryScreen({super.key});

  @override
  State<SelectCategoryScreen> createState() => _SelectCategoryScreenState();
}

class _SelectCategoryScreenState extends State<SelectCategoryScreen> {
  final CategoryRepository repo = CategoryRepository();
  String? selectedId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        centerTitle: true,
        title: Text(
          "Choose Your Service",
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: FutureBuilder<List<CategoryModel>>(
        future: repo.getCategories(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No services available"));
          }

          final categories = snapshot.data!;

          return Padding(
            padding: EdgeInsets.all(20.w),
            child: Column(
              children: [
                Expanded(
                  child: GridView.builder(
                    itemCount: categories.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      childAspectRatio: 0.75,
                      crossAxisSpacing: 15.w,
                      mainAxisSpacing: 20.h,
                    ),
                    itemBuilder: (context, index) {
                      final item = categories[index];
                      final isSelected = selectedId == item.id;

                      return InkWell(
                        borderRadius: BorderRadius.circular(16.r),
                        onTap: () {
                          setState(() {
                            selectedId = item.id;
                          });
                        },
                        child: Container(
                          padding: EdgeInsets.all(12.w),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF4F4F6),
                            borderRadius: BorderRadius.circular(16.r),
                            border: isSelected
                                ? Border.all(
                                    color: const Color(0xFF2F54EB),
                                    width: 2,
                                  )
                                : null,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _buildIcon(item.icon),
                              SizedBox(height: 10.h),
                              Text(
                                item.name,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 13.sp,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                SizedBox(height: 20.h),

                ElevatedButton(
                  onPressed: selectedId == null
                      ? null
                      : () {
                          Navigator.pushNamed(
                            context,
                            "/provider_signup",
                            arguments: {"categoryId": selectedId},
                          );
                        },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2F54EB),
                    disabledBackgroundColor: Colors.grey,
                    minimumSize: Size(double.infinity, 50.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                  ),
                  child: Text(
                    "Next",
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // --------------------------------------------------
  // 🔧 ICON MAPPER (Backend icon → Flutter Icon)
  // --------------------------------------------------

  Widget _buildIcon(String icon) {
    switch (icon) {
      case "icon-electrician":
        return Icon(Icons.electrical_services,
            size: 32.sp, color: Colors.blue);
      case "icon-plumber":
        return Icon(Icons.plumbing, size: 32.sp, color: Colors.blue);
      case "icon-cleaner":
        return Icon(Icons.cleaning_services,
            size: 32.sp, color: Colors.blue);
      case "icon-carpenter":
        return Icon(Icons.handyman, size: 32.sp, color: Colors.blue);
      case "icon-hvac":
        return Icon(Icons.ac_unit, size: 32.sp, color: Colors.blue);
      case "icon-appliance-repair":
        return Icon(Icons.build, size: 32.sp, color: Colors.blue);
      default:
        return Icon(Icons.miscellaneous_services,
            size: 32.sp, color: Colors.grey);
    }
  }
}
