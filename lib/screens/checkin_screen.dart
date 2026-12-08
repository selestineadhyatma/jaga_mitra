import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../state/merchant_store.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/ui.dart';

/// Sub-halaman "Scan QR Check-in Tamu".
class CheckinScreen extends StatelessWidget {
  const CheckinScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final st = context.watch<MerchantStore>();
    final list = st.confirmedBookings;

    return SubPage(
      title: 'Scan QR Check-in Tamu',
      children: [
        AppCard(
          child: Column(
            children: [
              const QrBox(seed: 'scan-merchant'),
              Text(
                'Arahkan kamera ke Tiket QR penyewa di APK Customer',
                textAlign: TextAlign.center,
                style: TS.s(12, FontWeight.w400, C.inkMuted),
              ),
            ],
          ),
        ),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CardTitle('Tamu Terjadwal (Klik untuk Check-in)'),
              for (final b in list)
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  decoration: const BoxDecoration(
                    border: Border(bottom: BorderSide(color: C.border)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(b.id, style: TS.s(12.5, FontWeight.w700, C.ink)),
                            Text(
                              '${b.venueName}, ${b.courtName}, ${b.slots.join(', ')}',
                              style: TS.s(11, FontWeight.w400, C.inkMuted),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      if (st.checkedIn.contains(b.id))
                        const AppBadge('Sudah Hadir', kind: BadgeKind.ok)
                      else
                        AppButton(
                          label: 'Check-in',
                          kind: BtnKind.ok,
                          small: true,
                          onTap: () {
                            st.checkIn(b.id);
                            showToast('Tiket ${b.id} berhasil Check-in!');
                          },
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
