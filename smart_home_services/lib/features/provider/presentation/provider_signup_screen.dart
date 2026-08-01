// features/provider/presentation/provider_signup_screen.dart


// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:latlong2/latlong.dart';
// import '../data/provider_repository.dart';

// class ProviderSignupScreen extends StatefulWidget {
//   const ProviderSignupScreen({super.key});

//   @override
//   State<ProviderSignupScreen> createState() => _ProviderSignupScreenState();
// }

// class _ProviderSignupScreenState extends State<ProviderSignupScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final repo = ProviderRepository();

//   // USER INFO
//   final firstName = TextEditingController();
//   final lastName = TextEditingController();
//   final email = TextEditingController();
//   final phone = TextEditingController();
//   final password = TextEditingController();

//   // PROVIDER INFO
//   final addressLine = TextEditingController();
//   final latitude = TextEditingController();
//   final longitude = TextEditingController();
//   final bio = TextEditingController();

//   int? radiusKm;
//   int? expYears;

//   bool loading = false;

//   @override
//   void didChangeDependencies() {
//     super.didChangeDependencies();
//     final args = ModalRoute.of(context)?.settings.arguments as Map?;
//     if (args == null || args["categoryId"] == null) {
//       WidgetsBinding.instance.addPostFrameCallback((_) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text("You must select a category first")),
//         );
//         Navigator.pop(context);
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final args = ModalRoute.of(context)?.settings.arguments as Map?;
//     final serviceCategoryId = args?["categoryId"];

//     if (serviceCategoryId == null) {
//       return const Scaffold(
//         body: Center(child: Text("No category selected")),
//       );
//     }

//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         elevation: 0.4,
//         backgroundColor: Colors.white,
//         centerTitle: true,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.black),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: Text(
//           "Provider Signup",
//           style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w600),
//         ),
//       ),
//       body: Padding(
//         padding: EdgeInsets.symmetric(horizontal: 20.w),
//         child: Form(
//           key: _formKey,
//           child: ListView(
//             children: [

//               _label("First Name"),
//               _input(firstName, "Enter first name", icon: Icons.person),

//               _label("Last Name"),
//               _input(lastName, "Enter last name", icon: Icons.person_outline),

//               _label("Email"),
//               _input(
//                 email,
//                 "Enter email",
//                 icon: Icons.email_outlined,
//                 isEmail: true,
//               ),

//               _label("Phone"),
//               _input(phone, "Enter phone", icon: Icons.phone),

//               _label("Password"),
//               _input(
//                 password,
//                 "Enter password",
//                 icon: Icons.lock_outline,
//                 obscure: true,
//               ),

//               _label("Address Line"),
//               _input(
//                 addressLine,
//                 "Enter address",
//                 icon: Icons.home_outlined,
//               ),

//               _label("Location"),
//               Row(
//                 children: [
//                   Expanded(
//                     child: _input(
//                       latitude,
//                       "Latitude",
//                       icon: Icons.location_on_outlined,
//                       readOnly: true,
//                     ),
//                   ),
//                   SizedBox(width: 10.w),
//                   Expanded(
//                     child: _input(
//                       longitude,
//                       "Longitude",
//                       icon: Icons.my_location_outlined,
//                       readOnly: true,
//                     ),
//                   ),
//                 ],
//               ),

//               TextButton.icon(
//                 onPressed: () async {
//                   final point =
//                       await Navigator.pushNamed(context, "/map_picker");
//                   if (point != null && point is LatLng) {
//                     setState(() {
//                       latitude.text = point.latitude.toString();
//                       longitude.text = point.longitude.toString();
//                     });
//                   }
//                 },
//                 icon: const Icon(Icons.map, color: Colors.blue),
//                 label: const Text(
//                   "Use Map Location",
//                   style: TextStyle(color: Colors.blue),
//                 ),
//               ),

//               _label("Service Radius (km)"),
//               _dropdown(
//                 value: radiusKm,
//                 hint: "Select radius",
//                 icon: Icons.social_distance,
//                 items: [5, 10, 15, 20, 25, 30],
//                 onChanged: (v) => setState(() => radiusKm = v),
//               ),

//               _label("Experience Years"),
//               _dropdown(
//                 value: expYears,
//                 hint: "Select years",
//                 icon: Icons.star_outline,
//                 items: [1, 2, 3, 5, 7, 10, 15],
//                 onChanged: (v) => setState(() => expYears = v),
//               ),

//               _label("Bio"),
//               _input(
//                 bio,
//                 "Short description",
//                 icon: Icons.info_outline,
//               ),

//               SizedBox(height: 25.h),

//               loading
//                   ? const Center(child: CircularProgressIndicator())
//                   : ElevatedButton(
//                       onPressed: () async {
//                         if (!_formKey.currentState!.validate()) return;

//                         if (radiusKm == null || expYears == null) {
//                           ScaffoldMessenger.of(context).showSnackBar(
//                             const SnackBar(
//                               content:
//                                   Text("Please select radius and experience"),
//                             ),
//                           );
//                           return;
//                         }

//                         try {
//                           setState(() => loading = true);

//                           await repo.registerProvider({
//                             "user": {
//                               "firstName": firstName.text,
//                               "lastName": lastName.text,
//                               "email": email.text,
//                               "phone": phone.text,
//                               "password": password.text,
//                             },
//                             "serviceCategoryId": serviceCategoryId,
//                             "fixedLatitude": double.parse(latitude.text),
//                             "fixedLongitude": double.parse(longitude.text),
//                             "addressLine": addressLine.text,
//                             "serviceRadiusKm": radiusKm,
//                             "experienceYears": expYears,
//                             "bio": bio.text,
//                           });

//                           setState(() => loading = false);

//                           Navigator.pushReplacementNamed(
//                               context, "/main_provider");
//                         } catch (e) {
//                           setState(() => loading = false);

//                           final msg = e
//                               .toString()
//                               .replaceFirst("Exception: ", "");

//                           ScaffoldMessenger.of(context).showSnackBar(
//                             SnackBar(
//                               content: Text(msg),
//                               backgroundColor: Colors.red,
//                             ),
//                           );
//                         }
//                       },
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: const Color(0xFF2F54EB),
//                         padding: EdgeInsets.symmetric(vertical: 16.h),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(16.r),
//                         ),
//                       ),
//                       child: Text(
//                         "Submit Application",
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 16.sp,
//                         ),
//                       ),
//                     ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // ---------------- UI HELPERS ----------------

//   Widget _label(String text) => Padding(
//         padding: EdgeInsets.only(top: 16.h, bottom: 6.h),
//         child: Text(
//           text,
//           style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w600),
//         ),
//       );

//   Widget _input(
//     TextEditingController c,
//     String hint, {
//     bool obscure = false,
//     bool isEmail = false,
//     bool readOnly = false,
//     IconData? icon,
//   }) {
//     return Container(
//       decoration: _box(),
//       child: TextFormField(
//         controller: c,
//         obscureText: obscure,
//         readOnly: readOnly,
//         validator: (v) {
//           if (v == null || v.isEmpty) return "Required";
//           if (isEmail && !v.contains("@")) return "Invalid email";
//           return null;
//         },
//         decoration: InputDecoration(
//           hintText: hint,
//           border: InputBorder.none,
//           prefixIcon:
//               icon == null ? null : Icon(icon, color: Colors.blue),
//           contentPadding:
//               EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
//         ),
//       ),
//     );
//   }

//   Widget _dropdown({
//     required int? value,
//     required String hint,
//     required List<int> items,
//     required Function(int?) onChanged,
//     IconData? icon,
//   }) {
//     return Container(
//       decoration: _box(),
//       padding: EdgeInsets.symmetric(horizontal: 16.w),
//       child: DropdownButtonHideUnderline(
//         child: DropdownButton<int>(
//           value: value,
//           hint: Row(
//             children: [
//               if (icon != null)
//                 Icon(icon, color: Colors.blue, size: 20),
//               if (icon != null) SizedBox(width: 8.w),
//               Text(hint),
//             ],
//           ),
//           items: items
//               .map((e) => DropdownMenuItem(
//                     value: e,
//                     child: Text("$e"),
//                   ))
//               .toList(),
//           onChanged: onChanged,
//         ),
//       ),
//     );
//   }

//   BoxDecoration _box() => BoxDecoration(
//         color: const Color(0xFFF4F4F6),
//         borderRadius: BorderRadius.circular(14.r),
//       );
// }
// features/provider/presentation/provider_signup_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:latlong2/latlong.dart';
import '../data/provider_repository.dart';

class ProviderSignupScreen extends StatefulWidget {
  const ProviderSignupScreen({super.key});

  @override
  State<ProviderSignupScreen> createState() => _ProviderSignupScreenState();
}

class _ProviderSignupScreenState extends State<ProviderSignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final repo = ProviderRepository();

  // USER INFO
  final firstName = TextEditingController();
  final lastName = TextEditingController();
  final email = TextEditingController();
  final phone = TextEditingController();
  final password = TextEditingController();

  // PROVIDER INFO
  final addressLine = TextEditingController();
  final latitude = TextEditingController();
  final longitude = TextEditingController();
  final bio = TextEditingController();

  int? radiusKm;
  int? expYears;

  bool loading = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)?.settings.arguments as Map?;
    if (args == null || args["categoryId"] == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("You must select a category first")),
        );
        Navigator.pop(context);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments as Map?;
    final serviceCategoryId = args?["categoryId"];

    if (serviceCategoryId == null) {
      return const Scaffold(
        body: Center(child: Text("No category selected")),
      );
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0.4,
        backgroundColor: Colors.white,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Provider Signup",
          style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w600),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              _label("First Name"),
              _input(firstName, "Enter first name", icon: Icons.person),

              _label("Last Name"),
              _input(lastName, "Enter last name", icon: Icons.person_outline),

              _label("Email"),
              _input(
                email,
                "Enter email",
                icon: Icons.email_outlined,
                isEmail: true,
              ),

              _label("Phone"),
              _input(phone, "Enter phone", icon: Icons.phone),

              _label("Password"),
              _input(
                password,
                "Enter password",
                icon: Icons.lock_outline,
                obscure: true,
              ),

              _label("Address Line"),
              _input(addressLine, "Enter address", icon: Icons.home_outlined),

              _label("Location"),
              Row(
                children: [
                  Expanded(
                    child: _input(
                      latitude,
                      "Latitude",
                      icon: Icons.location_on_outlined,
                      readOnly: true,
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: _input(
                      longitude,
                      "Longitude",
                      icon: Icons.my_location_outlined,
                      readOnly: true,
                    ),
                  ),
                ],
              ),

              TextButton.icon(
                onPressed: () async {
                  final point =
                      await Navigator.pushNamed(context, "/map_picker");
                  if (point != null && point is LatLng) {
                    setState(() {
                      latitude.text = point.latitude.toString();
                      longitude.text = point.longitude.toString();
                    });
                  }
                },
                icon: const Icon(Icons.map, color: Colors.blue),
                label: const Text(
                  "Use Map Location",
                  style: TextStyle(color: Colors.blue),
                ),
              ),

              _label("Service Radius (km)"),
              _dropdown(
                value: radiusKm,
                hint: "Select radius",
                icon: Icons.social_distance,
                items: [5, 10, 15, 20, 25, 30],
                onChanged: (v) => setState(() => radiusKm = v),
              ),

              _label("Experience Years"),
              _dropdown(
                value: expYears,
                hint: "Select years",
                icon: Icons.star_outline,
                items: [1, 2, 3, 5, 7, 10, 15],
                onChanged: (v) => setState(() => expYears = v),
              ),

              _label("Bio"),
              _input(bio, "Short description", icon: Icons.info_outline),

              SizedBox(height: 25.h),

              loading
                  ? const Center(child: CircularProgressIndicator())
                  : ElevatedButton(
                      onPressed: () async {
                        if (!_formKey.currentState!.validate()) return;

                        if (radiusKm == null || expYears == null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content:
                                  Text("Please select radius and experience"),
                            ),
                          );
                          return;
                        }

                        if (latitude.text.isEmpty ||
                            longitude.text.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content:
                                  Text("Please select location from map"),
                            ),
                          );
                          return;
                        }

                        try {
                          setState(() => loading = true);

                          await repo.registerProvider({
                            "user": {
                              "firstName": firstName.text,
                              "lastName": lastName.text,
                              "email": email.text,
                              "phone": phone.text,
                              "password": password.text,
                            },
                            "serviceCategoryId": serviceCategoryId,
                            "fixedLatitude":
                                double.tryParse(latitude.text) ?? 0,
                            "fixedLongitude":
                                double.tryParse(longitude.text) ?? 0,
                            "addressLine": addressLine.text,
                            "serviceRadiusKm": radiusKm,
                            "experienceYears": expYears,
                            "bio": bio.text,
                          });

                          setState(() => loading = false);

                          // ✅ نجاح الإنشاء
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                "Account created successfully. Please login.",
                              ),
                              backgroundColor: Colors.green,
                            ),
                          );

                          // ✅ الرجوع للـ Login
                          Navigator.pushNamedAndRemoveUntil(
                            context,
                            "/login",
                            (_) => false,
                          );
                        } catch (e) {
                          setState(() => loading = false);

                          final msg = e
                              .toString()
                              .replaceFirst("Exception: ", "");

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(msg),
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2F54EB),
                        padding: EdgeInsets.symmetric(vertical: 16.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16.r),
                        ),
                      ),
                      child: Text(
                        "Submit Application",
                        style:
                            TextStyle(color: Colors.white, fontSize: 16.sp),
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }

  // ================= UI HELPERS =================

  Widget _label(String text) => Padding(
        padding: EdgeInsets.only(top: 16.h, bottom: 6.h),
        child: Text(
          text,
          style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w600),
        ),
      );

  Widget _input(
    TextEditingController c,
    String hint, {
    bool obscure = false,
    bool isEmail = false,
    bool readOnly = false,
    IconData? icon,
  }) {
    return Container(
      decoration: _box(),
      child: TextFormField(
        controller: c,
        obscureText: obscure,
        readOnly: readOnly,
        validator: (v) {
          if (v == null || v.isEmpty) return "Required";
          if (isEmail && !v.contains("@")) return "Invalid email";
          return null;
        },
        decoration: InputDecoration(
          hintText: hint,
          border: InputBorder.none,
          prefixIcon:
              icon == null ? null : Icon(icon, color: Colors.blue),
          contentPadding:
              EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        ),
      ),
    );
  }

  Widget _dropdown({
    required int? value,
    required String hint,
    required List<int> items,
    required Function(int?) onChanged,
    IconData? icon,
  }) {
    return Container(
      decoration: _box(),
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<int>(
          value: value,
          hint: Row(
            children: [
              if (icon != null)
                Icon(icon, color: Colors.blue, size: 20),
              if (icon != null) SizedBox(width: 8.w),
              Text(hint),
            ],
          ),
          items: items
              .map((e) => DropdownMenuItem(
                    value: e,
                    child: Text("$e"),
                  ))
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  BoxDecoration _box() => BoxDecoration(
        color: const Color(0xFFF4F4F6),
        borderRadius: BorderRadius.circular(14.r),
      );
}
