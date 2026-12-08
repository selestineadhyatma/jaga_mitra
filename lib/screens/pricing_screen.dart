import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/models.dart';
import '../state/merchant_store.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/ui.dart';

/// Sub-halaman "Atur Harga Jam Sibuk".
class PricingScreen extends StatelessWidget {
  const PricingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final st = context.watch<MerchantStore>();
    final venue = st.venue;

    return SubPage(
      title: 'Atur Harga Jam Sibuk',
      subtitle: venue.name,
      children: [
        for (final s in venue.sports) _SportPricing(venue: venue, sport: s),
      ],
    );
  }
}

class _SportPricing extends StatelessWidget {
  const _SportPricing({required this.venue, required this.sport});

  final Venue venue;
  final Sport sport;

  @override
  Widget build(BuildContext context) {
    final courts = venue.courts.where((c) => c.sport == sport);
    final base = courts.isNotEmpty ? courts.first.basePrice : 150000;
    final peak = ((base * 1.65) / 5000).round() * 5000;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CardTitle('${sport.label} (Komisi ${sport.commission}%)'),
          _PriceRow(
            label: 'Pagi (07:00 – 12:00)',
            value: '${rupiah(base)}/jam',
          ),
          _PriceRow(
            label: 'Jam Sibuk (17:00 – 21:00)',
            value: '${rupiah(peak)}/jam',
            valueColor: C.accent,
          ),
          const _PriceRow(
            label: 'Akhir Pekan',
            value: '+10% Otomatis',
            last: true,
          ),
        ],
      ),
    );
  }
}

class _PriceRow extends StatelessWidget {
  const _PriceRow({
    required this.label,
    required this.value,
    this.valueColor = C.ink,
    this.last = false,
  });

  final String label;
  final String value;
  final Color valueColor;
  final bool last;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        border: last ? null : const Border(bottom: BorderSide(color: C.border)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(child: Text(label, style: TS.s(12, FontWeight.w400, C.ink))),
          const SizedBox(width: 12),
          Text(value, style: TS.s(12, FontWeight.w700, valueColor)),
        ],
      ),
    );
  }
}
