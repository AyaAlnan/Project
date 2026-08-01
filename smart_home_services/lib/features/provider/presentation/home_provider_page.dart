
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../requests/logic/ProviderRequestsCubit.dart';
import '../../requests/logic/ProviderRequestsState.dart';
import '../../requests/models/request_model.dart';
import 'package:flutter_application_1/core/api_services.dart';

class HomeProviderPage extends StatefulWidget {
  const HomeProviderPage({super.key});

  @override
  State<HomeProviderPage> createState() => _HomeProviderPageState();
}

class _HomeProviderPageState extends State<HomeProviderPage> {
  int selectedTab = 0;

  /// ⭐ Pending + Accepted + InProgress (من Cubit)
  List<RequestModel> normalRequests = [];

  /// ⭐ Completed (من API جديد)
  List<dynamic> completedRequests = [];

  bool loadingCompleted = false;

  @override
  void initState() {
    super.initState();
    context.read<ProviderRequestsCubit>().loadRequests();
  }

  // ---------------------------------------------------------
  // ⭐ تحميل Completed من API منفصل
  // ---------------------------------------------------------
  Future<void> loadCompletedFromApi() async {
    setState(() => loadingCompleted = true);

    try {
      final data = await ApiService().get("/api/providers/requests/completed");
      setState(() {
        completedRequests = (data is List) ? data : [];
      });
    } catch (e) {
      debugPrint("Error loading completed: $e");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Failed to load completed requests: $e")),
        );
      }
    } finally {
      if (mounted) setState(() => loadingCompleted = false);
    }
  }

  // ---------------------------------------------------------
  // ⭐ Format Date
  // ---------------------------------------------------------
  String formatDate(String iso) {
    if (iso.isEmpty) return "";
    try {
      final dt = DateTime.parse(iso).toLocal();
      return "${dt.day}/${dt.month}/${dt.year}";
    } catch (_) {
      return iso;
    }
  }

  // ---------------------------------------------------------
  // ⭐ واجهة الصفحة
  // ---------------------------------------------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),
      body: BlocListener<ProviderRequestsCubit, ProviderRequestsState>(
        listener: (context, state) {
          if (state is ProviderRequestsLoaded) {
            normalRequests = state.requests;
          }

          if (state is ProviderRequestCompleted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Job completed successfully")),
            );
            context.read<ProviderRequestsCubit>().loadRequests();

            // إذا بدك كمان يحدث completed فوراً:
            // if (selectedTab == 2) loadCompletedFromApi();
          }

          if (state is ProviderRequestsError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        child: BlocBuilder<ProviderRequestsCubit, ProviderRequestsState>(
          builder: (context, state) {
            // ---------------------------------------------------------
            // ⭐ الفلترة حسب التاب
            // ---------------------------------------------------------
            List<dynamic> filtered = [];

            if (selectedTab == 0) {
              filtered = normalRequests
                  .where((r) => r.status == "PENDING")
                  .toList();
            } else if (selectedTab == 1) {
              filtered = normalRequests
                  .where((r) =>
                      r.status == "ACCEPTED" || r.status == "IN_PROGRESS")
                  .toList();
            } else {
              filtered = completedRequests; // ⭐ من API الجديد
            }

            final isLoadingNormal =
                state is ProviderRequestsLoading && selectedTab != 2;

            return SafeArea(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(18.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "My Requests",
                      style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 14.h),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _tab("Pending", 0),
                        _tab("In Progress", 1),
                        _tab("Completed", 2),
                      ],
                    ),

                    SizedBox(height: 20.h),

                    if (isLoadingNormal)
                      const Center(child: CircularProgressIndicator())
                    else if (selectedTab == 2 && loadingCompleted)
                      const Center(child: CircularProgressIndicator())
                    else if (filtered.isEmpty)
                      const Center(child: Text("No requests"))
                    else
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch, // ✅ مهم
                        children:
                            filtered.map((r) => _requestCard(r)).toList(),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  // ---------------------------------------------------------
  // ⭐ Tabs
  // ---------------------------------------------------------
  Widget _tab(String text, int i) {
    final active = selectedTab == i;

    return GestureDetector(
      onTap: () async {
        setState(() => selectedTab = i);

        if (i == 2) {
          await loadCompletedFromApi(); // ⭐ جلب البيانات الجديدة
        }
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: active ? Colors.blue : Colors.grey.shade300,
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: active ? Colors.white : Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------
  // ⭐ request card — يدعم RequestModel و Map
  // ---------------------------------------------------------
  Widget _requestCard(dynamic r) {
    final isModel = r is RequestModel;

    final description =
        isModel ? r.problemDescription : (r["problemDescription"] ?? "");

    final date = isModel ? r.requestedDateTime : (r["requestedDateTime"] ?? "");

    final price = isModel ? r.price : (r["finalAmount"] ?? r["price"] ?? 0);

    final status = isModel ? r.status : (r["status"] ?? "COMPLETED");
    final isCompleted = !isModel || status == "COMPLETED";

    return SizedBox(
      width: double.infinity, // ✅ الكارد يمد
      child: Container(
        margin: EdgeInsets.only(bottom: 14.h),
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 6,
              offset: const Offset(0, 3),
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              description.toString(),
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 6.h),
            Text(formatDate(date.toString())),
            SizedBox(height: 8.h),
            Text(
              "\$$price",
              style: const TextStyle(
                color: Colors.green,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 14.h),

            // ⭐ لو Completed ما منعرض أي Buttons
            if (isCompleted)
              const Text(
                "Completed ✔",
                style: TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.w600,
                ),
              )
            else
              // ignore: unnecessary_cast
              _actions(r as RequestModel, context.read<ProviderRequestsCubit>()),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------
  // ⭐ ACTION BUTTONS
  // ---------------------------------------------------------
  Widget _actions(RequestModel r, ProviderRequestsCubit cubit) {
    if (r.status == "PENDING") {
      return Row(
        children: [
          Expanded(
            child: ElevatedButton(
              onPressed: () => cubit.accept(r.id),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14.r),
                ),
              ),
              child:
                  const Text("Accept", style: TextStyle(color: Colors.white)),
            ),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: ElevatedButton(
              onPressed: () => cubit.reject(r.id),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14.r),
                ),
              ),
              child:
                  const Text("Reject", style: TextStyle(color: Colors.white)),
            ),
          ),
        ],
      );
    }

    if (r.status == "ACCEPTED") {
      return SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () => cubit.start(r.id),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.orange,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14.r),
            ),
          ),
          child:
              const Text("Start Job", style: TextStyle(color: Colors.white)),
        ),
      );
    }

    if (r.status == "IN_PROGRESS") {
      return SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () {
            final controller = TextEditingController(text: r.price.toString());

            showDialog(
              context: context,
              builder: (_) => AlertDialog(
                title: const Text("Complete Job"),
                content: TextField(
                  controller: controller,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text("Cancel"),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      final value = double.tryParse(controller.text) ?? r.price;
                      Navigator.pop(context);
                      cubit.complete(r.id, value);
                    },
                    child: const Text("Confirm"),
                  )
                ],
              ),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14.r),
            ),
          ),
          child: const Text("Complete Job",
              style: TextStyle(color: Colors.white)),
        ),
      );
    }

    return const SizedBox();
  }
}
