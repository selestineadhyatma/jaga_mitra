import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/models.dart';
import '../state/merchant_store.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/dialogs.dart';
import '../widgets/ui.dart';

/// Sub-halaman "Lokasi & Jenis Lapangan" (multi-lokasi, multi-olahraga).
class LocationsScreen extends StatelessWidget {
  const LocationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final st = context.watch<MerchantStore>();
    final venues = st.myVenues;

    return SubPage(
      title: 'Lokasi & Jenis Lapangan',
      trailing: AppButton(
        label: '+ Lokasi',
        small: true,
        onTap: () => showAddVenueDialog(context),
      ),
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Text(
            'Satu akun Mitra dapat mengelola banyak lokasi dan 1–3 jenis '
            'olahraga di tiap lokasi. Perubahan langsung tampil di APK Customer.',
            style: TS.s(12, FontWeight.w400, C.inkMuted, height: 1.45),
          ),
        ),
        for (var idx = 0; idx < venues.length; idx++)
          _VenueCard(store: st, index: idx),
      ],
    );
  }
}

class _VenueCard extends StatelessWidget {
  const _VenueCard({required this.store, required this.index});

  final MerchantStore store;
  final int index;

  @override
  Widget build(BuildContext context) {
    final v = store.myVenues[index];

    return AppCard(
      borderColor: v.id == store.venueId ? C.accent : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    '${index + 1}. ${v.name}',
                    style: TS.s(13.5, FontWeight.w700, C.ink),
                  ),
                ),
                const SizedBox(width: 8),
                const AppBadge('Aktif', kind: BadgeKind.ok),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              '${v.city}, ${v.sports.length} Jenis Olahraga',
              style: TS.s(11.5, FontWeight.w400, C.inkMuted),
            ),
          ),
          for (final s in v.sports)
            Container(
              padding: const EdgeInsets.symmetric(vertical: 8),
              decoration: const BoxDecoration(
                border: Border(top: BorderSide(color: C.border)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(s.label, style: TS.s(12, FontWeight.w700, C.ink)),
                        Text(
                          v.courts
                              .where((c) => c.sport == s)
                              .map((c) => c.name)
                              .join(', '),
                          style: TS.s(11, FontWeight.w400, C.inkSecondary),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  AppBadge('Komisi ${s.commission}%', kind: BadgeKind.info),
                ],
              ),
            ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: AppButton(
                  label: '+ Tambah Jenis / Court',
                  kind: BtnKind.outline,
                  small: true,
                  block: true,
                  onTap: () => showAddCourtDialog(context, v.id),
                ),
              ),
              const SizedBox(width: 8),
              AppButton(
                label: 'Kelola',
                kind: BtnKind.dark,
                small: true,
                onTap: () {
                  store.selectVenue(v.id);
                  store.setTab(0);
                  Navigator.of(context).maybePop();
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
