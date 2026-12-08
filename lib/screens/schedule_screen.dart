import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/mock_data.dart';
import '../data/models.dart';
import '../state/merchant_store.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/dialogs.dart';
import '../widgets/ui.dart';
import 'checkin_screen.dart';

/// Tab "Jadwal" — slot per court per tanggal + blokir Walk-In kasir.
class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final st = context.watch<MerchantStore>();
    final venue = st.venue;
    final sport = st.sport;
    final sportCourts = st.sportCourts;
    final court = st.court;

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
                  style: TS.s(14.5, FontWeight.w800, C.ink),
                ),
              ),
              Text(
                'Jadwal & Blokir Walk-In',
                style: TS.s(11, FontWeight.w400, C.inkMuted),
              ),
            ],
          ),
          right: const AppBadge('Sinkron Live', kind: BadgeKind.info),
        ),
        Expanded(
          child: ListView(
            padding: pagePadding(context, withNav: true),
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 5),
                child: Text(
                  'Jenis Olahraga di Lokasi Ini',
                  style: TS.s(11, FontWeight.w700, C.inkMuted),
                ),
              ),
              _TabStrip(
                bottom: 10,
                children: [
                  for (final s in venue.sports)
                    _Tab(
                      label: s.label,
                      active: s == sport,
                      activeColor: C.accent,
                      onTap: () => st.setSport(s),
                    ),
                ],
              ),
              _TabStrip(
                bottom: 16,
                children: [
                  for (final c in sportCourts)
                    _Tab(
                      label: c.name,
                      active: court != null && c.id == court.id,
                      activeColor: C.ink,
                      onTap: () => st.setCourt(c.id),
                    ),
                ],
              ),
              _DateGrid(selected: st.dateId, onPick: st.setDate),
              if (court != null)
                for (final tpl in MockData.slotTemplates)
                  _SlotRow(store: st, court: court, tpl: tpl),
            ],
          ),
        ),
      ],
    );
  }
}

class _TabStrip extends StatelessWidget {
  const _TabStrip({required this.children, required this.bottom});

  final List<Widget> children;
  final double bottom;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: bottom),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            for (var i = 0; i < children.length; i++) ...[
              if (i > 0) const SizedBox(width: 8),
              children[i],
            ],
          ],
        ),
      ),
    );
  }
}

class _Tab extends StatelessWidget {
  const _Tab({
    required this.label,
    required this.active,
    required this.activeColor,
    required this.onTap,
  });

  final String label;
  final bool active;
  final Color activeColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: active ? activeColor : C.surface,
      shape: StadiumBorder(
        side: BorderSide(color: active ? activeColor : C.border),
      ),
      child: InkWell(
        onTap: onTap,
        customBorder: const StadiumBorder(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text(
            label,
            style: TS.s(12.5, FontWeight.w600, active ? C.white : C.inkSecondary),
          ),
        ),
      ),
    );
  }
}

class _DateGrid extends StatelessWidget {
  const _DateGrid({required this.selected, required this.onPick});

  final String selected;
  final ValueChanged<String> onPick;

  @override
  Widget build(BuildContext context) {
    const dates = MockData.dates;
    const cols = 4;
    final rows = (dates.length / cols).ceil();
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        children: [
          for (var r = 0; r < rows; r++)
            Padding(
              padding: EdgeInsets.only(top: r == 0 ? 0 : 8),
              child: Row(
                children: [
                  for (var c = 0; c < cols; c++) ...[
                    if (c > 0) const SizedBox(width: 8),
                    Expanded(
                      child: r * cols + c < dates.length
                          ? _DatePill(
                              date: dates[r * cols + c],
                              active: dates[r * cols + c].id == selected,
                              onTap: () => onPick(dates[r * cols + c].id),
                            )
                          : const SizedBox.shrink(),
                    ),
                  ],
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _DatePill extends StatelessWidget {
  const _DatePill({required this.date, required this.active, required this.onTap});

  final DateOption date;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: active ? C.ink : C.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(R.md),
        side: BorderSide(color: active ? C.ink : C.border),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(R.md),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
          child: Column(
            children: [
              Text(
                date.day,
                style: TS.s(11, FontWeight.w500, active ? C.white : C.inkMuted),
              ),
              Text(
                date.label,
                style: TS.s(13, FontWeight.w700, active ? C.white : C.ink),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SlotRow extends StatelessWidget {
  const _SlotRow({required this.store, required this.court, required this.tpl});

  final MerchantStore store;
  final Court court;
  final SlotTemplate tpl;

  @override
  Widget build(BuildContext context) {
    final info = store.slotInfo(court.id, store.dateId, tpl.time);
    final price = store.slotPrice(court, store.dateId, tpl.mult);

    String sub = '${rupiah(price)}, ${tpl.tier} (Kosong)';
    Widget action = AppButton(
      label: 'Blokir Walk-In',
      kind: BtnKind.outline,
      small: true,
      onTap: () {
        store.blockWalkIn(tpl.time);
        showToast('Jam ${tpl.time} diblokir Walk-In. Sinkron ke APK Customer!');
      },
    );

    switch (info.status) {
      case SlotStatus.walkin:
        sub = '${info.by}, 0% komisi';
        action = AppButton(
          label: 'Buka Slot',
          kind: BtnKind.outline,
          small: true,
          onTap: () {
            store.unblockWalkIn(tpl.time);
            showToast('Blokir Walk-In jam ${tpl.time} dibuka kembali.');
          },
        );
        break;
      case SlotStatus.booked:
        sub = info.by;
        action = AppBadge(
          'Scan QR',
          kind: BadgeKind.ok,
          onTap: () => pushPage(context, const CheckinScreen()),
        );
        break;
      case SlotStatus.hold:
        sub = info.by;
        action = const AppBadge('Hold 15m', kind: BadgeKind.warn);
        break;
      case SlotStatus.available:
        break;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: C.surface,
        borderRadius: BorderRadius.circular(R.md),
        border: Border.all(color: C.lineSoft),
        boxShadow: Sh.subtle,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(tpl.time, style: TS.s(13, FontWeight.w700, C.ink)),
                const SizedBox(height: 2),
                Text(sub, style: TS.s(11, FontWeight.w400, C.inkMuted)),
              ],
            ),
          ),
          const SizedBox(width: 12),
          action,
        ],
      ),
    );
  }
}
