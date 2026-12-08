import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../state/merchant_store.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/ui.dart';

/// Tab "Refund" — persetujuan pengajuan pembatalan dari penyewa.
class RefundsScreen extends StatelessWidget {
  const RefundsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final st = context.watch<MerchantStore>();

    return Column(
      children: [
        AppHeader(
          left: Text('Persetujuan Refund', style: TS.s(15, FontWeight.w700, C.ink)),
          right: AppBadge('${st.pendingRefunds} Perlu Cek', kind: BadgeKind.warn),
        ),
        Expanded(
          child: ListView(
            padding: pagePadding(context, withNav: true),
            children: [
              for (final r in st.refunds)
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                '${r.customer} (#${r.id})',
                                style: TS.s(13, FontWeight.w700, C.ink),
                              ),
                            ),
                            const SizedBox(width: 8),
                            AppBadge(
                              r.status,
                              kind: r.status == 'APPROVED'
                                  ? BadgeKind.ok
                                  : r.status == 'REJECTED'
                                      ? BadgeKind.danger
                                      : BadgeKind.warn,
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Text(
                          '${r.venueName}, ${r.court}\n'
                          '${r.schedule} (H-${r.hoursBefore} jam)',
                          style: TS.s(12, FontWeight.w400, C.inkMuted, height: 1.45),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          bottom: r.status == 'UNDER_REVIEW' ? 10 : 0,
                        ),
                        child: Text.rich(
                          TextSpan(
                            style: TS.s(12, FontWeight.w400, C.ink, height: 1.45),
                            children: [
                              const TextSpan(text: 'Hak Refund: '),
                              TextSpan(
                                text: '${r.refundPercent}% (${rupiah(r.refundAmount)})',
                                style: TS.s(12, FontWeight.w700, C.ink, height: 1.45),
                              ),
                              TextSpan(text: '\nAlasan: "${r.reason}"'),
                            ],
                          ),
                        ),
                      ),
                      if (r.status == 'UNDER_REVIEW')
                        Row(
                          children: [
                            Expanded(
                              child: AppButton(
                                label: 'Setujui',
                                kind: BtnKind.ok,
                                small: true,
                                block: true,
                                onTap: () {
                                  final res = st.decideRefund(r.id, approve: true);
                                  if (res != null) {
                                    showToast(
                                      'Refund #${res.id} disetujui & diproses via Payment Gateway.',
                                    );
                                  }
                                },
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: AppButton(
                                label: 'Tolak',
                                kind: BtnKind.outlineDanger,
                                small: true,
                                block: true,
                                onTap: () {
                                  final res = st.decideRefund(r.id, approve: false);
                                  if (res != null) {
                                    showToast('Refund #${res.id} ditolak.');
                                  }
                                },
                              ),
                            ),
                          ],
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
