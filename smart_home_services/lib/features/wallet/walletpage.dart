// features/wallet/walletpage.dart

import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/wallet/logic/wallet_cubit.dart';
import 'package:flutter_application_1/features/wallet/logic/wallet_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WalletPage extends StatefulWidget {
  const WalletPage({super.key});

  @override
  State<WalletPage> createState() => _WalletPageState();
}

class _WalletPageState extends State<WalletPage> {
  @override
  void initState() {
    super.initState();
    context.read<WalletCubit>().loadWallet();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocBuilder<WalletCubit, WalletState>(
        builder: (context, state) {
          if (state is WalletLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is WalletError) {
            return Center(
              child: Text(
                state.message,
                style: const TextStyle(color: Colors.red),
              ),
            );
          }

          if (state is WalletLoaded) {
            final balance = state.balance;
            final transactions = state.transactions;

            return Padding(
              padding: EdgeInsets.all(20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "My Wallet",
                    style: TextStyle(
                      fontSize: 22.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 20.h),

                  /// 🔵 Balance Card
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(24.w),
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Available Balance",
                            style: TextStyle(
                                fontSize: 16.sp, color: Colors.white70)),
                        SizedBox(height: 5.h),
                        Text("\$${balance.toStringAsFixed(2)}",
                            style: TextStyle(
                                fontSize: 32.sp,
                                fontWeight: FontWeight.bold,
                                color: Colors.white)),
                      ],
                    ),
                  ),

                  SizedBox(height: 30.h),
                  Text(
                    "Recent Transactions",
                    style: TextStyle(
                        fontSize: 18.sp, fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 10.h),

                  transactions.isEmpty
                      ? const Text(
                          "No transactions yet.",
                          style: TextStyle(color: Colors.grey),
                        )
                      : Expanded(
                          child: ListView.builder(
                            itemCount: transactions.length,
                            itemBuilder: (context, i) {
                              final tx = transactions[i];
                              final isPositive =
                                  (tx["amount"] as num) >= 0;

                              return _transaction(
                                tx["title"] ?? "Transaction",
                                "${isPositive ? "+" : "-"}\$${tx["amount"].abs()}",
                                isPositive ? Colors.green : Colors.red,
                              );
                            },
                          ),
                        ),
                ],
              ),
            );
          }

          return const SizedBox();
        },
      ),
    );
  }

  Widget _transaction(String title, String amount, Color color) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
              color: Colors.black12.withOpacity(0.05), blurRadius: 6)
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w500)),
          Text(amount,
              style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                  color: color)),
        ],
      ),
    );
  }
}
