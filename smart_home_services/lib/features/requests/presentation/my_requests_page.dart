// features/requests/presentation/my_requests_page.dart


import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../data/request_repo.dart';
import '../models/request_model.dart';
import 'rating_page.dart';
import '../logic/rating_cubit.dart';

class MyRequestsPage extends StatefulWidget {
  const MyRequestsPage({super.key});

  @override
  State<MyRequestsPage> createState() => _MyRequestsPageState();
}

class _MyRequestsPageState extends State<MyRequestsPage> {
  final repo = RequestRepository();
  List<RequestModel> requests = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadRequests();
  }

  Future<void> loadRequests() async {
    setState(() => loading = true);
    try {
      final data = await repo.getMyRequests();
      if (!mounted) return;
      setState(() {
        requests = data;
        loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => loading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Failed to load requests: $e")),
      );
    }
  }

  Future<void> cancel(String id) async {
    final ok = await repo.cancelRequest(id);
    if (!mounted) return;

    if (ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Request canceled ✔")),
      );
      await loadRequests();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Failed to cancel ❌")),
      );
    }
  }

  Color _badgeColor(String s) {
    switch (s) {
      case "PENDING":
        return const Color(0xffFDECC8);
      case "ACCEPTED":
        return const Color(0xffD6F5DD);
      case "COMPLETED":
        return const Color(0xffD6E8FF);
      default:
        return Colors.grey.shade300;
    }
  }

  Color _badgeText(String s) {
    switch (s) {
      case "PENDING":
        return const Color(0xffD49A00);
      case "ACCEPTED":
        return const Color(0xff2E8B57);
      case "COMPLETED":
        return const Color(0xff3A6AD6);
      default:
        return Colors.black;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.3,
        title: const Text("My Requests"),
      
        actions: [
          IconButton(
            onPressed: loadRequests,
            icon: const Icon(Icons.refresh),
          )
        ],
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : requests.isEmpty
              ? const Center(
                  child: Text("No requests",
                      style: TextStyle(color: Colors.grey)),
                )
              : ListView.builder(
                  padding: EdgeInsets.all(16.w),
                  itemCount: requests.length,
                  itemBuilder: (_, i) => _requestCard(requests[i]),
                ),
    );
  }

  Widget _requestCard(RequestModel r) {
    bool canRate =
        r.status == "COMPLETED" && r.paymentStatus == "PAID" && !r.isRated;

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
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // HEADER
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  r.problemDescription,
                  style: TextStyle(
                    fontSize: 17.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: _badgeColor(r.status),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  r.status,
                  style: TextStyle(
                    color: _badgeText(r.status),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 12.h),

          // PRICE
          Text(
            "${r.price} \$",
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w700,
            ),
          ),

          SizedBox(height: 14.h),

          // RATING STATUS
          Text(
            r.isRated ? "Rated ✔" : "Not Rated Yet",
            style: TextStyle(
              fontSize: 15.sp,
              fontWeight: FontWeight.w600,
              color: r.isRated ? Colors.green : Colors.grey.shade700,
            ),
          ),

          SizedBox(height: 14.h),

          // CANCEL
          if (r.status == "PENDING")
            SizedBox(
              width: double.infinity,
              height: 45.h,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14.r),
                  ),
                ),
                onPressed: () => cancel(r.id),
                child: const Text("Cancel Request",
                    style: TextStyle(color: Colors.white)),
              ),
            ),

          if (r.status == "PENDING") SizedBox(height: 10.h),

          // RATE
          if (canRate)
            SizedBox(
              width: double.infinity,
              height: 45.h,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14.r),
                  ),
                ),
                onPressed: () async {
                  final changed = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => BlocProvider(
                        create: (_) => RatingCubit(RequestRepository()),
                        child: RatingPage(requestId: r.id),
                      ),
                    ),
                  );

                  // ✅ إذا صفحة التقييم رجعت true → نعمل تحديث فوراً
                  if (changed == true) {
                    await loadRequests();
                  }
                },
                child: const Text("Rate Provider",
                    style: TextStyle(color: Colors.white)),
              ),
            ),
        ],
      ),
    );
  }
}
