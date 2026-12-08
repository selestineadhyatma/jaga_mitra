import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../state/merchant_store.dart';
import '../widgets/ui.dart';
import 'finance_screen.dart';
import 'refunds_screen.dart';
import 'schedule_screen.dart';
import 'store_screen.dart';

/// Kerangka utama: 4 tab (Toko, Jadwal, Refund, Keuangan) + navigasi pil melayang.
class MerchantShell extends StatelessWidget {
  const MerchantShell({super.key});

  @override
  Widget build(BuildContext context) {
    final st = context.watch<MerchantStore>();
    final pending = st.pendingRefunds;

    const pages = <Widget>[
      StoreScreen(),
      ScheduleScreen(),
      RefundsScreen(),
      FinanceScreen(),
    ];

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(child: pages[st.tab]),
          NavPill(
            index: st.tab,
            onTap: st.setTab,
            items: [
              const NavSpec('store', 'Toko'),
              const NavSpec('calendar', 'Jadwal'),
              NavSpec('refund', pending > 0 ? 'Refund ($pending)' : 'Refund'),
              const NavSpec('wallet', 'Keuangan'),
            ],
          ),
        ],
      ),
    );
  }
}
