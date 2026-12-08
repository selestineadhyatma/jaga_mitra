import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../state/merchant_store.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/ui.dart';

/// Tab "Keuangan" — saldo gabungan, escrow, rincian per lokasi, tarik dana.
class FinanceScreen extends StatelessWidget {
  const FinanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final st = context.watch<MerchantStore>();
    final count = st.myVenues.length;

    return Column(
      children: [
        AppHeader(
          left: Text(
            'Keuangan & Tarik Dana',
            style: TS.s(15, FontWeight.w700, C.ink),
          ),
        ),
        Expanded(
          child: ListView(
            padding: pagePadding(context, withNav: true),
            children: [
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Saldo Gabungan Bisa Ditarik ($count Lokasi)',
                      style: TS.s(11.5, FontWeight.w400, C.inkMuted),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Text(
                        rupiah(st.walletAvailable),
                        style: TS.s(23, FontWeight.w800, C.okInk, tabular: true),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Text(
                        'Rekening: BCA •••• 7710 (PT Arena Sport Nusantara)',
                        style: TS.s(11.5, FontWeight.w400, C.inkMuted),
                      ),
                    ),
                    AppButton(
                      label: 'Tarik ke Rekening Bank',
                      block: true,
                      onTap: () => showToast(st.withdraw()),
                    ),
                  ],
                ),
              ),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Dana Ditahan (Escrow)',
                            style: TS.s(13, FontWeight.w400, C.ink),
                          ),
                          Text(
                            rupiah(st.escrow),
                            style: TS.s(13, FontWeight.w700, C.ink),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      'Otomatis cair setelah jadwal main di seluruh cabang selesai.',
                      style: TS.s(11.5, FontWeight.w400, C.inkMuted),
                    ),
                  ],
                ),
              ),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const CardTitle('Rincian per Lokasi & Olahraga'),
                    const _BreakdownRow(
                      'Kemang Sport Hub (Padel & Futsal)',
                      'Rp5.250.000',
                    ),
                    const _BreakdownRow(
                      'BSD Arena Complex (Padel & Mini Soccer)',
                      'Rp3.200.000',
                    ),
                    _BreakdownRow(
                      'Tamu Walk-In Semua Cabang (0% komisi)',
                      rupiah(st.walkinRevenue),
                      last: true,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _BreakdownRow extends StatelessWidget {
  const _BreakdownRow(this.label, this.value, {this.last = false});

  final String label;
  final String value;
  final bool last;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 7),
      decoration: BoxDecoration(
        border: last ? null : const Border(bottom: BorderSide(color: C.border)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(label, style: TS.s(12.5, FontWeight.w400, C.ink)),
          ),
          const SizedBox(width: 12),
          Text(value, style: TS.s(12.5, FontWeight.w700, C.ink)),
        ],
      ),
    );
  }
}
