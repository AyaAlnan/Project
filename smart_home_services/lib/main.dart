// main.dart

// import 'package:flutter/material.dart';
// import 'package:flutter_application_1/features/home/data/home_repo.dart';
// import 'package:flutter_application_1/features/home/logic/home_cubit.dart';
// import 'package:flutter_application_1/features/location/data/location_repo.dart';
// import 'package:flutter_application_1/features/location/logic/location_cubit.dart';
// import 'package:flutter_application_1/features/provider/data/provider_repository.dart';
// import 'package:flutter_application_1/features/provider/logic/provider_cubit.dart';
// import 'package:flutter_application_1/features/requests/data/ProviderRequestsRepo.dart';
// import 'package:flutter_application_1/features/requests/logic/ProviderRequestsCubit.dart';
// import 'package:flutter_application_1/features/wallet/data/wallet_repository.dart';
// import 'package:flutter_application_1/features/wallet/logic/wallet_cubit.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';

// import 'app_router.dart';
// import 'features/auth/data/auth_repository.dart';
// import 'features/auth/logic/auth_cubit.dart';

// void main() {
//   runApp(const MainApp());
// }

// class MainApp extends StatelessWidget {
//   const MainApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return ScreenUtilInit(
//       designSize: const Size(390, 844),
//       minTextAdapt: true,
//       builder: (_, __) {
//         return MultiBlocProvider(
//           providers: [
//             BlocProvider(create: (_) => AuthCubit(AuthRepository())),
//             BlocProvider(create: (_) => ProviderCubit(ProviderRepository())),
//             BlocProvider(create: (_) => HomeCubit(HomeRepository())),
//             BlocProvider(create: (_) => LocationCubit(LocationRepository())),
//             BlocProvider(
//       create: (_) => ProviderRequestsCubit(ProviderRequestsRepository()),
      
//     ),
//     BlocProvider(create: (_) => WalletCubit(WalletRepository())),

//           ],
//           child: MaterialApp(
//             debugShowCheckedModeBanner: false,
//             onGenerateRoute: AppRouter().onGenerateRoute,
//             initialRoute: "/login",
//           ),
//         );
//       },
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/home/data/home_repo.dart';
import 'package:flutter_application_1/features/home/logic/home_cubit.dart';
import 'package:flutter_application_1/features/location/data/location_repo.dart';
import 'package:flutter_application_1/features/location/logic/location_cubit.dart';
import 'package:flutter_application_1/features/provider/data/provider_repository.dart';
import 'package:flutter_application_1/features/provider/logic/provider_cubit.dart';
import 'package:flutter_application_1/features/requests/data/ProviderRequestsRepo.dart';

import 'package:flutter_application_1/features/requests/logic/ProviderRequestsCubit.dart';
import 'package:flutter_application_1/features/wallet/data/wallet_repository.dart';
import 'package:flutter_application_1/features/wallet/logic/wallet_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'app_router.dart';
import 'features/auth/data/auth_repository.dart';
import 'features/auth/logic/auth_cubit.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      builder: (_, __) {
        return MultiBlocProvider(
          providers: [
            BlocProvider(create: (_) => AuthCubit(AuthRepository())),
            BlocProvider(create: (_) => ProviderCubit(ProviderRepository())),
            BlocProvider(create: (_) => HomeCubit(HomeRepository())),
            BlocProvider(create: (_) => LocationCubit(LocationRepository())),
            BlocProvider(
              create: (_) =>
                   ProviderRequestsCubit(ProviderRequestsRepository()),
                  //  ProviderRequestsCubit(RequestsRepository ()),

            ),
            BlocProvider(create: (_) => WalletCubit(WalletRepository())),
          ],
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            onGenerateRoute: AppRouter().onGenerateRoute,
            initialRoute: "/", // ✅ يبدأ من Splash
          ),
        );
      },
    );
  }
}
