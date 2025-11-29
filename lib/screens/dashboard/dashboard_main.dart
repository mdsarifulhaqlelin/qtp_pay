import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dashboard_screen.dart';
import 'wallet_screen.dart';
import 'team_screen.dart';
import 'bonus_screen.dart';
import 'settings_screen.dart';

class DashboardMain extends StatefulWidget {
  const DashboardMain({super.key});

  @override
  State<DashboardMain> createState() => _DashboardMainState();
}

class _DashboardMainState extends State<DashboardMain> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    DashboardScreen(),
    WalletScreen(),
    TeamScreen(),
    BonusScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _screens),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'welcome'.tr),
          BottomNavigationBarItem(icon: Icon(Icons.account_balance_wallet), label: 'wallet'.tr),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'team'.tr),
          BottomNavigationBarItem(icon: Icon(Icons.card_giftcard), label: 'bonus'.tr),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'settings'.tr),
        ],
      ),
    );
  }
}
