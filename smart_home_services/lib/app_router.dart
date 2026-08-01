// app_router.dart

// import 'package:flutter/material.dart';


// // AUTH
// import 'features/auth/presentation/login_screen.dart';
// import 'features/auth/presentation/signup_screen.dart';

// // PROVIDER SIGNUP FLOW
// import 'features/provider/presentation/select_category_screen.dart';
// import 'features/provider/presentation/provider_signup_screen.dart';
// import 'features/provider/presentation/map_picker_screen.dart';

// // USER HOME (with bottom nav)
// import 'features/home/presentation/main_home_shell.dart';

// // PROVIDER HOME (مهم جداً)
// import 'features/provider/presentation/home_provider_page.dart';

// class AppRouter {
//   Route onGenerateRoute(RouteSettings settings) {
//     switch (settings.name) {
//       case "/login":
//         return MaterialPageRoute(builder: (_) => const LoginScreen());

//       case "/signup":
//         return MaterialPageRoute(builder: (_) => const SignupScreen());

//       case "/select_category":
//         return MaterialPageRoute(builder: (_) => const SelectCategoryScreen());

//       case "/provider_signup":
//         return MaterialPageRoute(builder: (_) => const ProviderSignupScreen());

//       case "/map_picker":
//         return MaterialPageRoute(builder: (_) => const MapPickerScreen());

//       /// USER HOME (with bottom nav)
//       case "/home_user":
//         return MaterialPageRoute(builder: (_) => const MainHomeShell());

//       /// PROVIDER HOME 👇👇👇 بالتحديد هاد الناقص
//       case "/home_provider":
//         return MaterialPageRoute(builder: (_) => const HomeProviderPage());

//       default:
//         return MaterialPageRoute(builder: (_) => const LoginScreen());
//     }
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/provider/presentation/MainHomeProviderShell.dart';

// SPLASH
import 'features/splash/presentation/splash_screen.dart';

// AUTH
import 'features/auth/presentation/login_screen.dart';
import 'features/auth/presentation/signup_screen.dart';

// PROVIDER SIGNUP FLOW
import 'features/provider/presentation/select_category_screen.dart';
import 'features/provider/presentation/provider_signup_screen.dart';
import 'features/provider/presentation/map_picker_screen.dart';

// USER HOME
import 'features/home/presentation/main_home_shell.dart';

// PROVIDER HOME
import 'features/provider/presentation/home_provider_page.dart';

class AppRouter {
  Route onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {

      /// SPLASH
      case "/":
        return MaterialPageRoute(builder: (_) => const SplashScreen());

      /// AUTH
      case "/login":
        return MaterialPageRoute(builder: (_) => const LoginScreen());

      case "/signup":
        return MaterialPageRoute(builder: (_) => const SignupScreen());

      /// PROVIDER SIGNUP
      case "/select_category":
        return MaterialPageRoute(builder: (_) => const SelectCategoryScreen());

      // case "/provider_signup":
      //   return MaterialPageRoute(builder: (_) => const ProviderSignupScreen());
      case "/provider_signup":
  return MaterialPageRoute(
    builder: (_) => const ProviderSignupScreen(),
    settings: settings,
  );
case "/main_provider":
  return MaterialPageRoute(
    builder: (_) => const MainHomeProviderShell(),
  );


      case "/map_picker":
        return MaterialPageRoute(builder: (_) => const MapPickerScreen());

      /// USER HOME
      case "/home_user":
        return MaterialPageRoute(builder: (_) => const MainHomeShell());

      /// PROVIDER HOME
      case "/home_provider":
        return MaterialPageRoute(builder: (_) => const HomeProviderPage());

      default:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
    }
  }
}
