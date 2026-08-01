// features/home/presentation/main_home_shell.dart


import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/api_services.dart';

// الصفحات
import 'package:flutter_application_1/features/home/presentation/home_user_page.dart';
import 'package:flutter_application_1/features/home/presentation/ProfilePage.dart';
import 'package:flutter_application_1/features/requests/presentation/my_requests_page.dart';
import 'package:flutter_application_1/features/requests/presentation/approvals_page.dart';
import 'package:flutter_application_1/features/wallet/walletpage.dart';

class MainHomeShell extends StatefulWidget {
  const MainHomeShell({super.key});

  @override
  State<MainHomeShell> createState() => _MainHomeShellState();
}

class _MainHomeShellState extends State<MainHomeShell> {
  int _currentIndex = 0;
  bool ready = false; // ⬅️ مهم

  final List<Widget> _pages = const [
    HomeUserScreen(),
    MyRequestsPage(),
    ApprovalsPage(),
    WalletPage(),
    ProfilePage(),
  ];

  @override
  void initState() {
    super.initState();
    _initToken();
  }

  /// 🔐 تحميل التوكن وحقنه داخل ApiService
  Future<void> _initToken() async {
    await ApiService().loadTokenFromStorage();
    setState(() => ready = true);
  }

  @override
  Widget build(BuildContext context) {
    /// ⏳ Loader قبل ما يجهز التوكن
    if (!ready) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),

      body: SafeArea(
        child: IndexedStack(
          index: _currentIndex,
          children: _pages,
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,

        onTap: (index) => setState(() => _currentIndex = index),

        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
              icon: Icon(Icons.receipt_long), label: "Requests"),
          BottomNavigationBarItem(
              icon: Icon(Icons.check_circle), label: "Approvals"),
          BottomNavigationBarItem(
              icon: Icon(Icons.wallet), label: "Wallet"),
          BottomNavigationBarItem(
              icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
