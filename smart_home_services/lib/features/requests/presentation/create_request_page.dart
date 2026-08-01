// features/requests/presentation/create_request_page.dart


import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/home/presentation/main_home_shell.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';

import '../../location/logic/location_cubit.dart';
import '../../location/logic/location_state.dart';
import '../data/request_repo.dart';

class CreateRequestPage extends StatefulWidget {
  final String categoryId;
  final String categoryName;
  final String providerId;
  final double price;

  const CreateRequestPage({
    super.key,
    required this.categoryId,
    required this.categoryName,
    required this.providerId,
    required this.price,
  });

  @override
  State<CreateRequestPage> createState() => _CreateRequestPageState();
}

class _CreateRequestPageState extends State<CreateRequestPage> {
  final TextEditingController descController = TextEditingController();
  final RequestRepository repo = RequestRepository();

  String? selectedLocationId;
  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  String paymentMethod = "CASH";
  File? selectedImage;

  @override
  void initState() {
    super.initState();
    context.read<LocationCubit>().loadLocations();
  }

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final file = await picker.pickImage(source: ImageSource.gallery);
    if (file != null) setState(() => selectedImage = File(file.path));
  }

  Future<void> submitRequest() async {
    if (selectedLocationId == null ||
        selectedDate == null ||
        selectedTime == null ||
        descController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields")),
      );
      return;
    }

    final dt = DateTime(
      selectedDate!.year,
      selectedDate!.month,
      selectedDate!.day,
      selectedTime!.hour,
      selectedTime!.minute,
    ).toUtc();

    final body = {
      "serviceCategoryId": widget.categoryId,
      "userLocationId": selectedLocationId,
      "problemDescription": descController.text,
      "requestedDateTime": dt.toIso8601String(),
      "photoUrl": selectedImage?.path ?? "",
      "paymentMethod": paymentMethod,
      "price": widget.price,
      "providerId": widget.providerId,
    };

    final success = await repo.createRequest(body);

    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Request Sent Successfully")),
      );

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (_) => const MainHomeShell(),
        ),
        (route) => false,
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Failed to send request")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Book Service",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
      ),

      body: ListView(
        padding: EdgeInsets.all(20.w),
        children: [
          _infoCard(
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Service Type",
                    style: TextStyle(fontSize: 14.sp, color: Colors.grey)),
                SizedBox(height: 6.h),
                Text(widget.categoryName,
                    style: TextStyle(
                        fontSize: 17.sp, fontWeight: FontWeight.bold)),
              ],
            ),
          ),

          SizedBox(height: 20.h),

          Text("Select Location",
              style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w600)),
          SizedBox(height: 10.h),

          /// 🔒 SAFE LOCATION HANDLING
          BlocBuilder<LocationCubit, LocationState>(
            builder: (context, state) {
              if (state is LocationsLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state is LocationsLoaded) {
                final locs = state.locations;

                // ✅ إذا ما في Locations
                if (locs.isEmpty) {
                  selectedLocationId = null;
                  return Container(
                    padding: EdgeInsets.all(14.w),
                    decoration: _boxDecoration(),
                    child: const Text(
                      "No locations found. Please add a location first.",
                      style: TextStyle(color: Colors.grey),
                    ),
                  );
                }

                // ✅ في Locations
                selectedLocationId ??= locs.first.id;

                return Container(
                  padding: EdgeInsets.symmetric(horizontal: 14.w),
                  decoration: _boxDecoration(),
                  child: DropdownButton<String>(
                    value: selectedLocationId,
                    isExpanded: true,
                    underline: const SizedBox(),
                    items: locs.map((loc) {
                      return DropdownMenuItem(
                        value: loc.id,
                        child: Text(loc.locationName),
                      );
                    }).toList(),
                    onChanged: (val) {
                      setState(() => selectedLocationId = val);
                    },
                  ),
                );
              }

              return const SizedBox();
            },
          ),

          SizedBox(height: 20.h),

          Text("Description",
              style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w600)),
          SizedBox(height: 10.h),

          Container(
            padding: EdgeInsets.all(14.w),
            decoration: _boxDecoration(),
            child: TextField(
              controller: descController,
              maxLines: 4,
              decoration: const InputDecoration(
                border: InputBorder.none,
                hintText: "Describe your problem...",
              ),
            ),
          ),

          SizedBox(height: 20.h),

          Text("Preferred Date",
              style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w600)),
          SizedBox(height: 10.h),

          GestureDetector(
            onTap: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: DateTime.now(),
                firstDate: DateTime.now(),
                lastDate: DateTime(2030),
              );
              if (picked != null) setState(() => selectedDate = picked);
            },
            child: _inputTile(
              icon: Icons.calendar_month,
              text: selectedDate == null
                  ? "Select Date"
                  : "${selectedDate!.month}/${selectedDate!.day}/${selectedDate!.year}",
            ),
          ),

          SizedBox(height: 20.h),

          Text("Preferred Time",
              style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w600)),
          SizedBox(height: 10.h),

          GestureDetector(
            onTap: () async {
              final picked = await showTimePicker(
                context: context,
                initialTime: TimeOfDay.now(),
              );
              if (picked != null) setState(() => selectedTime = picked);
            },
            child: _inputTile(
              icon: Icons.access_time,
              text: selectedTime == null
                  ? "Select Time"
                  : selectedTime!.format(context),
            ),
          ),

          SizedBox(height: 20.h),

          Text("Problem Photo (optional)",
              style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w600)),
          SizedBox(height: 10.h),

          GestureDetector(
            onTap: pickImage,
            child: Container(
              height: 150.h,
              decoration: _boxDecoration(),
              child: selectedImage == null
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.camera_alt,
                              color: Colors.grey, size: 35),
                          SizedBox(height: 8.h),
                          Text("Tap to upload image",
                              style: TextStyle(color: Colors.grey)),
                        ],
                      ),
                    )
                  : ClipRRect(
                      borderRadius: BorderRadius.circular(16.r),
                      child:
                          Image.file(selectedImage!, fit: BoxFit.cover),
                    ),
            ),
          ),

          SizedBox(height: 20.h),

          Text("Payment Method",
              style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w600)),
          SizedBox(height: 10.h),

          Container(
            padding: EdgeInsets.all(14.w),
            decoration: _boxDecoration(),
            child: Column(
              children: [
                RadioListTile(
                  title: const Text("Cash"),
                  value: "CASH",
                  groupValue: paymentMethod,
                  onChanged: (v) =>
                      setState(() => paymentMethod = v!),
                ),
                RadioListTile(
                  title: const Text("Wallet"),
                  value: "WALLET",
                  groupValue: paymentMethod,
                  onChanged: (v) =>
                      setState(() => paymentMethod = v!),
                ),
              ],
            ),
          ),

          SizedBox(height: 20.h),

          SizedBox(
            height: 50.h,
            child: ElevatedButton(
              onPressed: submitRequest,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14.r),
                ),
              ),
              child: Text(
                "Submit Request",
                style:
                    TextStyle(fontSize: 17.sp, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoCard(Widget child) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: _boxDecoration(),
      child: child,
    );
  }

  Widget _inputTile({required IconData icon, required String text}) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 16.h),
      decoration: _boxDecoration(),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey),
          SizedBox(width: 12.w),
          Text(text),
        ],
      ),
    );
  }

  BoxDecoration _boxDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16.r),
      boxShadow: [
        BoxShadow(
          color: Colors.black12.withOpacity(0.05),
          blurRadius: 6,
          offset: const Offset(0, 3),
        ),
      ],
    );
  }
}
