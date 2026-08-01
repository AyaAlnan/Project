// features/auth/presentation/signup_screen.dart


import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../logic/auth_cubit.dart';
import '../logic/auth_state.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final first = TextEditingController();
    final last = TextEditingController();
    final email = TextEditingController();
    final phone = TextEditingController();
    final pass = TextEditingController();

    return Scaffold(
      backgroundColor: Colors.white,

      /// 🔙 زر الرجوع
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 28.w),
        child: BlocConsumer<AuthCubit, AuthState>(
          listener: (context, state) {
            if (state is AuthInitial) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content:
                      Text("Account created successfully. Please login."),
                  backgroundColor: Colors.green,
                ),
              );

              Navigator.pushNamedAndRemoveUntil(
                context,
                "/login",
                (_) => false,
              );
            }

            if (state is AuthError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
          builder: (context, state) {
            return ListView(
              children: [
                SizedBox(height: 20.h),

                Text(
                  "Create Account",
                  style: TextStyle(
                    fontSize: 22.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 20.h),

                _input(first, "First Name"),
                _input(last, "Last Name"),
                _input(email, "Email"),
                _input(phone, "Phone Number"),
                _input(pass, "Password", obscure: true),

                SizedBox(height: 30.h),

                state is AuthLoading
                    ? const Center(child: CircularProgressIndicator())
                    : ElevatedButton(
                        onPressed: () {
                          if (first.text.isEmpty ||
                              last.text.isEmpty ||
                              email.text.isEmpty ||
                              phone.text.isEmpty ||
                              pass.text.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content:
                                    Text("Please fill all fields"),
                              ),
                            );
                            return;
                          }

                          context.read<AuthCubit>().register({
                            "firstName": first.text.trim(),
                            "lastName": last.text.trim(),
                            "email": email.text.trim(),
                            "phone": phone.text.trim(),
                            "password": pass.text.trim(),
                          });
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          padding:
                              EdgeInsets.symmetric(vertical: 14.h),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                        ),
                        child: Text(
                          "Create Account",
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: Colors.white,
                          ),
                        ),
                      ),

                SizedBox(height: 20.h),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _input(
    TextEditingController c,
    String hint, {
    bool obscure = false,
  }) {
    return Container(
      margin: EdgeInsets.only(top: 14.h),
      decoration: BoxDecoration(
        color: const Color(0xFFF4F4F6),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: TextField(
        controller: c,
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
