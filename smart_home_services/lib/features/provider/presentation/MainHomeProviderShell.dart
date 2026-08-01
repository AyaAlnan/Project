// features/provider/presentation/MainHomeProviderShell.dart

import 'package:flutter/material.dart';

import 'package:flutter_application_1/features/provider/presentation/home_provider_page.dart';
import 'package:flutter_application_1/features/provider/presentation/provider_profile_page.dart';
import 'package:flutter_application_1/features/wallet/walletpage.dart';
import '../../../core/api_services.dart';

class MainHomeProviderShell extends StatefulWidget {
  const MainHomeProviderShell({super.key});

  @override
  State<MainHomeProviderShell> createState() =>
      _MainHomeProviderShellState();
}

class _MainHomeProviderShellState extends State<MainHomeProviderShell> {
  int _currentIndex = 0;
  bool ready = false;

  final List<Widget> _pages = const [
    HomeProviderPage(),
    WalletPage(),
   ProviderProfilePage(),
  ];

  @override
  void initState() {
    super.initState();
    _initToken();
  }

  Future<void> _initToken() async {
    await ApiService().loadTokenFromStorage();
    setState(() => ready = true);
  }

  @override
  Widget build(BuildContext context) {
    if (!ready) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined), label: "Home"),
          BottomNavigationBarItem(
              icon: Icon(Icons.wallet_outlined), label: "Wallet"),
          BottomNavigationBarItem(
              icon: Icon(Icons.person_outline), label: "Profile"),
        ],
      ),
    );
  }
}
