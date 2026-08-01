// features/location/presentation/add_location_page.dart


import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:latlong2/latlong.dart';
import '../logic/location_cubit.dart';
import '../models/location_model.dart';

class AddLocationPage extends StatefulWidget {
  final LocationModel? editLocation;

  const AddLocationPage({super.key, this.editLocation});

  @override
  State<AddLocationPage> createState() => _AddLocationPageState();
}

class _AddLocationPageState extends State<AddLocationPage> {
  final nameController = TextEditingController();
  final streetController = TextEditingController();
  final floorController = TextEditingController();
  final notesController = TextEditingController();

  LatLng? pickedPoint;
  bool isDefault = false;

  @override
  void initState() {
    super.initState();

    /// Edit Mode → تعبئة البيانات
    if (widget.editLocation != null) {
      final loc = widget.editLocation!;
      nameController.text = loc.locationName;
      streetController.text = loc.street;
      floorController.text = loc.buildingFloor;
      notesController.text = loc.additionalNotes;
      pickedPoint = LatLng(loc.latitude, loc.longitude);
      isDefault = loc.isDefault;
    }
  }

  void _openMap() async {
    final result = await Navigator.pushNamed(context, "/map_picker");

    if (result != null && result is LatLng) {
      setState(() => pickedPoint = result);
    }
  }

  void _saveLocation() {
    /// 🔒 Validation: جميع الحقول مطلوبة
    if (nameController.text.trim().isEmpty ||
        streetController.text.trim().isEmpty ||
        floorController.text.trim().isEmpty ||
        notesController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields")),
      );
      return;
    }

    if (pickedPoint == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Choose location from map")),
      );
      return;
    }

    final body = {
      "locationName": nameController.text,
      "street": streetController.text,
      "buildingFloor": floorController.text,
      "additionalNotes": notesController.text,
      "latitude": pickedPoint!.latitude,
      "longitude": pickedPoint!.longitude,
      "isDefault": isDefault,
    };

    /// ADD أو UPDATE
    if (widget.editLocation == null) {
      context.read<LocationCubit>().addLocation(body);
    } else {
      context
          .read<LocationCubit>()
          .updateLocation(widget.editLocation!.id, body);
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.editLocation != null;

    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.4,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: Text(
          isEdit ? "Edit Address" : "Add Address",
          style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w600),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 15.h),
        child: ListView(
          children: [
            _label("Location Name *"),
            _input(nameController, "Enter name (Home / Work / ...)"),

            _label("Street *"),
            _input(streetController, "Street name"),

            _label("Building / Floor *"),
            _input(floorController, "Apt 5 or Floor 2"),

            _label("Notes *"),
            _input(notesController, "Additional notes"),

            _label("Location *"),
            Row(
              children: [
                Expanded(
                  child: _smallInput(
                    pickedPoint?.latitude.toStringAsFixed(5) ?? "",
                    "Latitude",
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: _smallInput(
                    pickedPoint?.longitude.toStringAsFixed(5) ?? "",
                    "Longitude",
                  ),
                ),
              ],
            ),

            SizedBox(height: 10.h),

            GestureDetector(
              onTap: _openMap,
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 16.h),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 226, 226, 235),
                  borderRadius: BorderRadius.circular(14.r),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.location_on, color: Color(0xFF2F54EB)),
                    SizedBox(width: 8.w),
                    Text(
                      "Choose From Map",
                      style: TextStyle(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF2F54EB),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 20.h),

            Row(
              children: [
                Checkbox(
                  value: isDefault,
                  onChanged: (v) => setState(() => isDefault = v!),
                ),
                const Text("Set as default address"),
              ],
            ),

            SizedBox(height: 25.h),

            SizedBox(
              height: 50.h,
              child: ElevatedButton(
                onPressed: _saveLocation,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 20, 63, 219),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                ),
                child: Text(
                  isEdit ? "Update Address" : "Save Address",
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _label(String text) => Padding(
        padding: EdgeInsets.only(top: 16.h, bottom: 6.h),
        child: Text(
          text,
          style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w600),
        ),
      );

  Widget _input(TextEditingController c, String hint) {
    return Container(
      decoration: _boxDecoration(),
      child: TextField(
        controller: c,
        decoration: InputDecoration(
          hintText: hint,
          border: InputBorder.none,
          contentPadding:
              EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        ),
      ),
    );
  }

  Widget _smallInput(String value, String hint) {
    return Container(
      height: 55.h,
      decoration: _boxDecoration(),
      child: TextField(
        enabled: false,
        decoration: InputDecoration(
          hintText: value.isEmpty ? hint : value,
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        ),
      ),
    );
  }

  BoxDecoration _boxDecoration() => BoxDecoration(
        color: const Color(0xFFF4F4F6),
        borderRadius: BorderRadius.circular(14.r),
      );
}
