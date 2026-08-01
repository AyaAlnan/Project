// features/location/presentation/locations_page.dart


// import 'package:flutter/material.dart';
// import 'package:flutter_application_1/features/location/logic/location_cubit.dart';
// import 'package:flutter_application_1/features/location/logic/location_state.dart';
// import 'package:flutter_application_1/features/location/presentation/add_location_page.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';

// class LocationsPage extends StatefulWidget {
//   const LocationsPage({super.key});

//   @override
//   State<LocationsPage> createState() => _LocationsPageState();
// }

// class _LocationsPageState extends State<LocationsPage> {
//   @override
//   void initState() {
//     super.initState();
//     Future.microtask(() {
//       context.read<LocationCubit>().loadLocations();
//     });
//   }

//   void _confirmDelete(String id) {
//     showDialog(
//       context: context,
//       builder: (_) => AlertDialog(
//         title: const Text("Delete Address"),
//         content: const Text("Are you sure you want to delete this address?"),
//         actions: [
//           TextButton(
//             child: const Text("Cancel"),
//             onPressed: () => Navigator.pop(context),
//           ),
//           TextButton(
//             child: const Text("Delete", style: TextStyle(color: Colors.red)),
//             onPressed: () async {
//               Navigator.pop(context);
//               await context.read<LocationCubit>().deleteLocation(id);
//             },
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xffF3F4F8),

//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0.5,
//         title: Text(
//           "My Addresses",
//           style: TextStyle(
//             fontSize: 20.sp,
//             fontWeight: FontWeight.w700,
//             color: Colors.black,
//           ),
//         ),
//         centerTitle: true,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.black),
//           onPressed: () => Navigator.pop(context),
//         ),
//       ),

//       body: BlocBuilder<LocationCubit, LocationState>(
//         builder: (context, state) {
//           if (state is LocationsLoading) {
//             return const Center(child: CircularProgressIndicator(color: Colors.blue));
//           }

//           if (state is LocationsError) {
//             return Center(child: Text(state.message));
//           }

//           if (state is LocationsLoaded) {
//             if (state.locations.isEmpty) {
//               return const Center(child: Text("No saved addresses"));
//             }

//             return ListView.separated(
//               padding: EdgeInsets.all(20.w),
//               physics: const BouncingScrollPhysics(),
//               itemCount: state.locations.length,
//               separatorBuilder: (_, __) => SizedBox(height: 14.h),
//               itemBuilder: (context, index) {
//                 final loc = state.locations[index];

//                 return Container(
//                   padding: EdgeInsets.all(18.w),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(20.r),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(0.04),
//                         blurRadius: 8,
//                         offset: const Offset(0, 3),
//                       ),
//                     ],
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       /// TOP ROW — name + default switch
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Row(
//                             children: [
//                               Icon(Icons.location_on,
//                                   color: Colors.blue, size: 22.sp),
//                               SizedBox(width: 8.w),
//                               Text(
//                                 loc.locationName,
//                                 style: TextStyle(
//                                   fontSize: 17.sp,
//                                   fontWeight: FontWeight.w700,
//                                 ),
//                               ),
//                             ],
//                           ),

//                           Switch(
//                             value: loc.isDefault,
//                             activeColor: Colors.blue,
//                             onChanged: (_) {
//                               context.read<LocationCubit>().setDefaultLocation(loc.id);
//                             },
//                           ),
//                         ],
//                       ),

//                       SizedBox(height: 6.h),

//                       /// STREET
//                       Text(
//                         loc.street,
//                         style: TextStyle(
//                           fontSize: 14.sp,
//                           color: Colors.black87,
//                         ),
//                       ),

//                       if (loc.isDefault)
//                         Padding(
//                           padding: EdgeInsets.only(top: 6.h),
//                           child: Container(
//                             padding: EdgeInsets.symmetric(
//                                 horizontal: 10.w, vertical: 4.h),
//                             decoration: BoxDecoration(
//                               color: Colors.blue.withOpacity(0.08),
//                               borderRadius: BorderRadius.circular(12.r),
//                             ),
//                             child: Text(
//                               "Default Address",
//                               style: TextStyle(
//                                 color: Colors.blue,
//                                 fontSize: 12.sp,
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//                           ),
//                         ),

//                       SizedBox(height: 14.h),

//                       /// EDIT + DELETE ROW
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.end,
//                         children: [
//                           IconButton(
//                             icon: const Icon(Icons.edit, color: Colors.orange),
//                             onPressed: () {
//                               Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                   builder: (_) => AddLocationPage(editLocation: loc),
//                                 ),
//                               );
//                             },
//                           ),
//                           SizedBox(width: 5.w),
//                           IconButton(
//                             icon: const Icon(Icons.delete, color: Colors.red),
//                             onPressed: () => _confirmDelete(loc.id),
//                           )
//                         ],
//                       )
//                     ],
//                   ),
//                 );
//               },
//             );
//           }

//           return const SizedBox();
//         },
//       ),

//       bottomNavigationBar: Padding(
//         padding: EdgeInsets.all(20.w),
//         child: SizedBox(
//           height: 55.h,
//           child: ElevatedButton(
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Colors.blue,
//               elevation: 2,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(18.r),
//               ),
//             ),
//             onPressed: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (_) => const AddLocationPage()),
//               );
//             },
//             child: Text(
//               "Add new address",
//               style: TextStyle(
//                 fontSize: 17.sp,
//                 color: Colors.white,
//                 fontWeight: FontWeight.w700,
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
// features/location/presentation/locations_page.dart

import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/location/logic/location_cubit.dart';
import 'package:flutter_application_1/features/location/logic/location_state.dart';
import 'package:flutter_application_1/features/location/presentation/add_location_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LocationsPage extends StatefulWidget {
  const LocationsPage({super.key});

  @override
  State<LocationsPage> createState() => _LocationsPageState();
}

class _LocationsPageState extends State<LocationsPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<LocationCubit>().loadLocations();
    });
  }

  void _confirmDelete(String id) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
        title: const Text("Delete Address"),
        content: const Text("Are you sure you want to delete this address?"),
        actions: [
          TextButton(
            child: const Text("Cancel"),
            onPressed: () => Navigator.pop(context),
          ),
          TextButton(
            child: const Text("Delete", style: TextStyle(color: Colors.red)),
            onPressed: () async {
              Navigator.pop(context);
              await context.read<LocationCubit>().deleteLocation(id);
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        centerTitle: true,
        title: Text(
          "My Addresses",
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.w700,
            color: Colors.black87,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: BlocBuilder<LocationCubit, LocationState>(
        builder: (context, state) {
          if (state is LocationsLoading) {
            return const Center(
                child: CircularProgressIndicator(color: Colors.blue));
          }

          if (state is LocationsError) {
            return Center(child: Text(state.message));
          }

          if (state is LocationsLoaded) {
            if (state.locations.isEmpty) {
              return const Center(
                child: Text("No saved addresses",
                    style: TextStyle(fontSize: 16)),
              );
            }

            return ListView.separated(
              padding: EdgeInsets.all(20.w),
              itemCount: state.locations.length,
              separatorBuilder: (_, __) => SizedBox(height: 14.h),
              itemBuilder: (context, index) {
                final loc = state.locations[index];

                return Container(
                  padding: EdgeInsets.all(20.w),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20.r),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// 🔵 ICON + Name + Default Switch
                      Row(
                        children: [
                          Container(
                            height: 42.h,
                            width: 42.h,
                            decoration: BoxDecoration(
                              color: Colors.blue.withOpacity(0.12),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(Icons.location_on,
                                size: 26.sp, color: Colors.blue),
                          ),
                          SizedBox(width: 12.w),

                          Expanded(
                            child: Text(
                              loc.locationName,
                              style: TextStyle(
                                fontSize: 17.sp,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),

                          Switch(
                            value: loc.isDefault,
                            activeThumbColor: Colors.blue,
                            onChanged: (_) {
                              context
                                  .read<LocationCubit>()
                                  .setDefaultLocation(loc.id);
                            },
                          ),
                        ],
                      ),

                      SizedBox(height: 10.h),

                      /// 📍 Street
                      Text(
                        loc.street,
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: Colors.black87,
                          height: 1.3,
                        ),
                      ),

                      if (loc.isDefault)
                        Padding(
                          padding: EdgeInsets.only(top: 10.h),
                          child: Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 12.w, vertical: 5.h),
                            decoration: BoxDecoration(
                              color: Colors.blue.withOpacity(0.08),
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            child: Text(
                              "Default Address",
                              style: TextStyle(
                                color: Colors.blue,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),

                      SizedBox(height: 16.h),

                      /// ✏️ EDIT + DELETE Buttons
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          _actionButton(Icons.edit, Colors.orange, () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => AddLocationPage(
                                  editLocation: loc,
                                ),
                              ),
                            );
                          }),
                          SizedBox(width: 12.w),
                          _actionButton(Icons.delete, Colors.red, () {
                            _confirmDelete(loc.id);
                          }),
                        ],
                      )
                    ],
                  ),
                );
              },
            );
          }

          return const SizedBox();
        },
      ),

      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(20.w),
        child: SizedBox(
          height: 55.h,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18.r),
              ),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AddLocationPage()),
              );
            },
            child: Text(
              "Add new address",
              style: TextStyle(
                fontSize: 17.sp,
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// 🌟 Small Action Button
  Widget _actionButton(IconData icon, Color color, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.r),
      child: Container(
        padding: EdgeInsets.all(10.w),
        decoration: BoxDecoration(
          color: color.withOpacity(0.12),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Icon(icon, color: color, size: 22.sp),
      ),
    );
  }
}
