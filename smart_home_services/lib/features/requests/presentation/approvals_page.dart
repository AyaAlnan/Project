

import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/requests/data/request_repo.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../models/request_model.dart';

class ApprovalsPage extends StatefulWidget {
  const ApprovalsPage({super.key});

  @override
  State<ApprovalsPage> createState() => _ApprovalsPageState();
}

class _ApprovalsPageState extends State<ApprovalsPage> {
  final repo = RequestRepository();
  List<RequestModel> list = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    setState(() => loading = true);
    try {
      final data = await repo.getPendingApprovals();
      if (!mounted) return;
      setState(() {
        list = data;
        loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => loading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Failed to load approvals: $e ")),
      );
    }
  }

  Future<void> approve(String id) async {
    final ok = await repo.approveRequest(id);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(ok ? "Payment Approved!" : "Failed to approve")),
    );

    if (!ok) return;

    // ✅ تحديث مباشر: شيل العنصر فوراً
    setState(() {
      list.removeWhere((e) => e.id == id);
    });

    // ✅ (اختياري) تأكيد من السيرفر
    // await loadData();
  }

  // ⭐ دالة تنسيق التاريخ
  String formatDate(String iso) {
    try {
      final dt = DateTime.parse(iso).toLocal();
      final months = [
        "Jan",
        "Feb",
        "Mar",
        "Apr",
        "May",
        "Jun",
        "Jul",
        "Aug",
        "Sep",
        "Oct",
        "Nov",
        "Dec"
      ];

      String month = months[dt.month - 1];
      String day = dt.day.toString();
      String year = dt.year.toString();

      String hour =
          (dt.hour % 12 == 0 ? 12 : dt.hour % 12).toString().padLeft(2, '0');
      String minute = dt.minute.toString().padLeft(2, '0');
      String ampm = dt.hour >= 12 ? "PM" : "AM";

      return "$month $day, $year – $hour:$minute $ampm";
    } catch (_) {
      return iso;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.3,
       
        title: const Text("Approvals"),
        actions: [
          IconButton(
            onPressed: loadData,
            icon: const Icon(Icons.refresh),
          )
        ],
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : list.isEmpty
              ? const Center(
                  child: Text(
                    "No Pending Approvals",
                    style: TextStyle(color: Colors.grey),
                  ),
                )
              : ListView.builder(
                  padding: EdgeInsets.all(16.w),
                  itemCount: list.length,
                  itemBuilder: (_, i) => _approvalCard(list[i]),
                ),
    );
  }

  Widget _approvalCard(RequestModel r) {
    return Container(
      margin: EdgeInsets.only(bottom: 18.h),
      padding: EdgeInsets.all(18.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            r.problemDescription,
            style: TextStyle(fontSize: 17.sp, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8.h),
          Row(
            children: [
              Icon(Icons.access_time, size: 16.sp, color: Colors.grey),
              SizedBox(width: 6.w),
              Text(
                formatDate(r.requestedDateTime),
                style: TextStyle(color: Colors.grey.shade700, fontSize: 13.sp),
              ),
            ],
          ),
          SizedBox(height: 14.h),
          Text(
            "Final Amount:",
            style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
          ),
          Text(
            "${r.finalAmount} \$",
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: Colors.blue.shade700,
            ),
          ),
          SizedBox(height: 10.h),
          Text(
            "Payment Method: ${r.paymentMethod}",
            style: TextStyle(fontSize: 14.sp, color: Colors.grey.shade700),
          ),
          SizedBox(height: 20.h),
          SizedBox(
            height: 45.h,
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => approve(r.id),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14.r),
                ),
              ),
              child: const Text(
                "Approve Payment",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
