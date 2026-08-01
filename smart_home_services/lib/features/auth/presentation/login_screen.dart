// features/auth/presentation/login_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../logic/auth_cubit.dart';
import '../logic/auth_state.dart';
import '../../provider/presentation/MainHomeProviderShell.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final email = TextEditingController();
    final pass = TextEditingController();

    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 28.w),
        child: BlocConsumer<AuthCubit, AuthState>(
          listener: (context, state) {
            if (state is AuthSuccess) {
              // 🔥 تحويل حسب الدور
              if (state.role == "USER") {
                Navigator.pushReplacementNamed(
                  context,
                  "/home_user",
                  arguments: {
                    "firstName": state.firstName,
                    "lastName": state.lastName,
                  },
                );
              } else if (state.role == "PROVIDER") {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const MainHomeProviderShell(),
                  ),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Unknown role")),
                );
              }
            }

            if (state is AuthError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message)),
              );
            }
          },
          builder: (context, state) {
            return ListView(
              children: [
                SizedBox(height: 60.h),

                /// ICON
                CircleAvatar(
                  radius: 36.r,
                  backgroundColor: const Color(0xFF2F54EB),
                  child: Icon(
                    Icons.home_outlined,
                    size: 36.sp,
                    color: Colors.white,
                  ),
                ),

                SizedBox(height: 20.h),

                /// TITLE
                Center(
                  child: Text(
                    "Welcome to HomeFix",
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                SizedBox(height: 4.h),

                Center(
                  child: Text(
                    "Sign in to continue",
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: Colors.grey,
                    ),
                  ),
                ),

                SizedBox(height: 40.h),

                /// EMAIL
                Text("Email",
                    style: TextStyle(
                        fontSize: 15.sp, fontWeight: FontWeight.w500)),
                SizedBox(height: 8.h),

                _buildField(
                  controller: email,
                  hint: "Enter your email",
                ),

                SizedBox(height: 20.h),

                /// PASSWORD
                Text("Password",
                    style: TextStyle(
                        fontSize: 15.sp, fontWeight: FontWeight.w500)),
                SizedBox(height: 8.h),

                _buildField(
                  controller: pass,
                  hint: "Enter your password",
                  obscure: true,
                ),

                SizedBox(height: 8.h),

                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    "Forgot Password?",
                    style: TextStyle(
                      color: Colors.blue.shade700,
                      fontSize: 14.sp,
                    ),
                  ),
                ),

                SizedBox(height: 50.h),

                /// LOGIN BUTTON
                state is AuthLoading
                    ? const Center(child: CircularProgressIndicator())
                    : SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            context.read<AuthCubit>().login(
                                  email.text.trim(),
                                  pass.text.trim(),
                                );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF2F54EB),
                            padding:
                                EdgeInsets.symmetric(vertical: 14.h),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16.r),
                            ),
                          ),
                          child: Text(
                            "Login",
                            style: TextStyle(
                                fontSize: 16.sp, color: Colors.white),
                          ),
                        ),
                      ),

                SizedBox(height: 50.h),

                /// SIGN UP
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Don't have an account? ",
                        style: TextStyle(fontSize: 14.sp)),
                    InkWell(
                      onTap: () =>
                          Navigator.pushNamed(context, "/signup"),
                      child: Text(
                        "Sign Up",
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: const Color(0xFF2F54EB),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 20.h),

                /// PROVIDER JOIN
                Center(
                  child: InkWell(
                    onTap: () =>
                        Navigator.pushNamed(context, "/select_category"),
                    child: Text(
                      "Service Provider? Join as Provider",
                      style: TextStyle(
                        fontSize: 15.sp,
                        color: const Color(0xFF2F54EB),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 24.h),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildField({
    required TextEditingController controller,
    required String hint,
    bool obscure = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF4F4F6),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: TextField(
        controller: controller,
        obscureText: obscure,
        decoration: InputDecoration(
          hintText: hint,
          border: InputBorder.none,
          contentPadding:
              EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        ),
      ),
    );
  }
}
