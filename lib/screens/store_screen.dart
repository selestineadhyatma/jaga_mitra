import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/models.dart';
import '../state/merchant_store.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/app_icon.dart';
import '../widgets/dialogs.dart';
import '../widgets/ui.dart';
import 'checkin_screen.dart';
import 'locations_screen.dart';
import 'pricing_screen.dart';

/// Tab "Toko" — ringkasan cabang, saldo, dan menu kelola venue.
class StoreScreen extends StatelessWidget {
  const StoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final st = context.watch<MerchantStore>();
    final venue = st.venue;
    final isOpen = st.isOpen(venue);
    final stats = st.statsFor(venue);
    final myVenues = st.myVenues;
    final sportNames = venue.sports.map((s) => s.label).join(' & ');

    return Column(
      children: [
        AppHeader(
          left: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InkWell(
                onTap: () => showSwitchVenueDialog(context),
                child: Text(
                  '${venue.name} ▾',
                  style: TS.s(15, FontWeight.w800, C.ink),
                ),
              ),
              Text(
                '${venue.sports.length} Jenis ($sportNames), ${isOpen ? 'Buka' : 'Tutup'}',
                style: TS.s(11, FontWeight.w600, isOpen ? C.ok : C.danger),
              ),
            ],
          ),
          right: PillButton(
            label: '${myVenues.length} Lokasi',
            onTap: () => pushPage(context, const LocationsScreen()),
          ),
        ),
        Expanded(
          child: ListView(
            padding: pagePadding(context, withNav: true),
            children: [
              // ---- Aktivitas cabang ini
              AppCard(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Aktivitas Cabang Ini',
                            style: TS.s(13, FontWeight.w700, C.ink),
                          ),
                          SecLink('Lihat jadwal', onTap: () => st.setTab(1)),
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        _StatBox(
                          value: '${stats.booked}',
                          label: 'Siap Main',
                          first: true,
                        ),
                        _StatBox(
                          value: '${stats.hold}',
                          label: 'Hold Bayar',
                          valueColor: C.warn,
                        ),
                        _StatBox(
                          value: '${stats.refundPending}',
                          label: 'Minta Batal',
                          valueColor: C.danger,
                          labelColor: C.dangerInk,
                        ),
                        _StatBox(
                          value: '${stats.walkin}',
                          label: 'Walk-In',
                          valueColor: C.okInk,
                          labelColor: C.okInk,
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // ---- Saldo gabungan
              AppCard(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Saldo Gabungan (${myVenues.length} Lokasi)',
                            style: TS.s(11.5, FontWeight.w400, C.inkMuted),
                          ),
                          Text(
                            rupiah(st.walletAvailable),
                            style: TS.s(19, FontWeight.w800, C.ink, tabular: true),
                          ),
                          Text(
                            'Escrow: ${rupiah(st.escrow)}',
                            style: TS.s(11, FontWeight.w400, C.inkMuted),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    AppButton(
                      label: 'Tarik Dana',
                      small: true,
                      onTap: () => showToast(st.withdraw()),
                    ),
                  ],
                ),
              ),

              // ---- Menu kelola venue
              const CardTitle('Menu Kelola Venue'),
              GridView(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  mainAxisExtent: 118,
                ),
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.zero,
                children: [
                  _MenuTile(
                    icon: 'layers',
                    color: C.accentInk,
                    label: 'Lokasi & Jenis',
                    onTap: () => pushPage(context, const LocationsScreen()),
                  ),
                  _MenuTile(
                    icon: 'ban',
                    color: C.okInk,
                    label: 'Blokir Walk-In',
                    onTap: () => st.setTab(1),
                  ),
                  _MenuTile(
                    icon: 'qr',
                    color: C.infoInk,
                    label: 'Scan Check-in',
                    onTap: () => pushPage(context, const CheckinScreen()),
                  ),
                  _MenuTile(
                    icon: 'wallet',
                    color: C.warnInk,
                    label: 'Harga Sibuk',
                    onTap: () => pushPage(context, const PricingScreen()),
                  ),
                  _MenuTile(
                    icon: 'refund',
                    color: C.accentInk,
                    label: 'Cek Refund (${stats.refundPending})',
                    onTap: () => st.setTab(2),
                  ),
                  _MenuTile(
                    icon: 'alert',
                    color: C.dangerInk,
                    label: 'Tutup Darurat',
                    onTap: () => showEmergencyDialog(context),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _StatBox extends StatelessWidget {
  const _StatBox({
    required this.value,
    required this.label,
    this.valueColor = C.ink,
    this.labelColor = C.inkMuted,
    this.first = false,
  });

  final String value;
  final String label;
  final Color valueColor;
  final Color labelColor;
  final bool first;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.only(left: first ? 0 : 8),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
        decoration: BoxDecoration(
          border: first
              ? null
              : const Border(left: BorderSide(color: C.border)),
        ),
        child: Column(
          children: [
            Text(value, style: TS.s(18, FontWeight.w800, valueColor, tabular: true)),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TS.s(10.5, FontWeight.w600, labelColor),
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuTile extends StatelessWidget {
  const _MenuTile({
    required this.icon,
    required this.color,
    required this.label,
    required this.onTap,
  });

  final String icon;
  final Color color;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: C.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(R.md),
        side: const BorderSide(color: C.border),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(R.md),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: 40,
                height: 40,
                child: Center(child: AppIcon(icon, size: 20, color: color)),
              ),
              const SizedBox(height: 8),
              Text(
                label,
                textAlign: TextAlign.center,
                style: TS.s(11.5, FontWeight.w600, C.ink),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
