import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/mock_data.dart';
import '../data/models.dart';
import '../state/merchant_store.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'ui.dart';

/// Kartu modal (padanan `.modal-card`): lebar maks 370, radius 28, padding 24.
class _ModalCard extends StatelessWidget {
  const _ModalCard({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.all(16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 370),
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: C.surface,
              borderRadius: BorderRadius.circular(R.xl),
              boxShadow: Sh.modal,
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: children,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FormGroup extends StatelessWidget {
  const _FormGroup({required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Text(label, style: TS.s(12, FontWeight.w600, C.inkSecondary)),
          ),
          child,
        ],
      ),
    );
  }
}

InputDecoration _fieldDecoration() {
  OutlineInputBorder b(Color color, [double w = 1]) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(R.sm),
        borderSide: BorderSide(color: color, width: w),
      );
  return InputDecoration(
    isDense: true,
    filled: true,
    fillColor: C.surface,
    contentPadding: const EdgeInsets.all(12),
    enabledBorder: b(C.borderStrong),
    focusedBorder: b(C.accent, 1.5),
    border: b(C.borderStrong),
  );
}

Color _barrier() => C.scrim;

// ======================================================================
// Pilih lokasi cabang
// ======================================================================
Future<void> showSwitchVenueDialog(BuildContext context) {
  return showDialog<void>(
    context: context,
    barrierColor: _barrier(),
    builder: (ctx) {
      final st = ctx.read<MerchantStore>();
      return _ModalCard(
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Text(
              'Pilih Lokasi Cabang',
              style: TS.s(15, FontWeight.w700, C.ink),
            ),
          ),
          for (final v in st.myVenues)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: AppButton(
                block: true,
                kind: st.venueId == v.id ? BtnKind.primary : BtnKind.outline,
                label:
                    '${v.name} (${v.sports.map((s) => s.label).join(', ')})',
                onTap: () {
                  st.selectVenue(v.id);
                  Navigator.of(ctx).pop();
                },
              ),
            ),
        ],
      );
    },
  );
}

// ======================================================================
// Tambah jenis / court
// ======================================================================
Future<void> showAddCourtDialog(BuildContext context, String venueId) {
  return showDialog<void>(
    context: context,
    barrierColor: _barrier(),
    builder: (_) => _AddCourtDialog(venueId: venueId),
  );
}

class _AddCourtDialog extends StatefulWidget {
  const _AddCourtDialog({required this.venueId});

  final String venueId;

  @override
  State<_AddCourtDialog> createState() => _AddCourtDialogState();
}

class _AddCourtDialogState extends State<_AddCourtDialog> {
  Sport _sport = Sport.padel;
  final _name = TextEditingController(text: 'Court Baru 1');
  final _price = TextEditingController(text: '180000');

  @override
  void dispose() {
    _name.dispose();
    _price.dispose();
    super.dispose();
  }

  void _save() {
    final st = context.read<MerchantStore>();
    final v = st.venues.firstWhere((x) => x.id == widget.venueId);
    final name = _name.text.trim().isEmpty ? 'Court Baru' : _name.text.trim();
    final price = int.tryParse(_price.text.trim()) ?? 150000;
    st.addCourt(
      venueId: widget.venueId,
      sport: _sport,
      name: name,
      basePrice: price == 0 ? 150000 : price,
    );
    Navigator.of(context).pop();
    showToast('${_sport.label} ($name) ditambahkan ke ${v.name}!');
  }

  @override
  Widget build(BuildContext context) {
    final st = context.read<MerchantStore>();
    final v = st.venues.firstWhere((x) => x.id == widget.venueId);
    return _ModalCard(
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Text(
            'Tambah Lapangan di ${v.name}',
            style: TS.s(15, FontWeight.w700, C.ink),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Text(
            'Bisa menambah jenis olahraga baru di tempat yang sama.',
            style: TS.s(12, FontWeight.w400, C.inkMuted),
          ),
        ),
        _FormGroup(
          label: 'Jenis Olahraga',
          child: DropdownButtonFormField<Sport>(
            value: _sport,
            isExpanded: true,
            decoration: _fieldDecoration(),
            style: TS.s(13, FontWeight.w400, C.ink),
            items: [
              for (final s in Sport.values)
                DropdownMenuItem(
                  value: s,
                  child: Text('${s.label} (Komisi ${s.commission}%)'),
                ),
            ],
            onChanged: (s) => setState(() => _sport = s ?? _sport),
          ),
        ),
        _FormGroup(
          label: 'Nama Lapangan',
          child: TextField(
            controller: _name,
            style: TS.s(13, FontWeight.w400, C.ink),
            cursorColor: C.accent,
            decoration: _fieldDecoration(),
          ),
        ),
        _FormGroup(
          label: 'Harga Mulai / Jam (Rp)',
          child: TextField(
            controller: _price,
            keyboardType: TextInputType.number,
            style: TS.s(13, FontWeight.w400, C.ink),
            cursorColor: C.accent,
            decoration: _fieldDecoration(),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: AppButton(
                label: 'Batal',
                kind: BtnKind.outline,
                onTap: () => Navigator.of(context).pop(),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(child: AppButton(label: 'Simpan', onTap: _save)),
          ],
        ),
      ],
    );
  }
}

// ======================================================================
// Tambah lokasi cabang baru
// ======================================================================
Future<void> showAddVenueDialog(BuildContext context) {
  return showDialog<void>(
    context: context,
    barrierColor: _barrier(),
    builder: (_) => const _AddVenueDialog(),
  );
}

class _AddVenueDialog extends StatefulWidget {
  const _AddVenueDialog();

  @override
  State<_AddVenueDialog> createState() => _AddVenueDialogState();
}

class _AddVenueDialogState extends State<_AddVenueDialog> {
  final _name = TextEditingController(text: 'Senayan Sport Corner');
  String _city = MockData.cities.first;
  Sport _sport = Sport.padel;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _save() {
    final st = context.read<MerchantStore>();
    final name = _name.text.trim().isEmpty ? 'Cabang Baru' : _name.text.trim();
    st.addVenue(name: name, city: _city, sport: _sport);
    Navigator.of(context).pop();
    showToast(
      'Lokasi baru "$name" berhasil ditambahkan dan langsung tampil di APK Customer!',
    );
  }

  @override
  Widget build(BuildContext context) {
    return _ModalCard(
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Text(
            'Tambah Lokasi Cabang Baru',
            style: TS.s(15, FontWeight.w700, C.ink),
          ),
        ),
        _FormGroup(
          label: 'Nama Tempat / Venue',
          child: TextField(
            controller: _name,
            style: TS.s(13, FontWeight.w400, C.ink),
            cursorColor: C.accent,
            decoration: _fieldDecoration(),
          ),
        ),
        _FormGroup(
          label: 'Kota',
          child: DropdownButtonFormField<String>(
            value: _city,
            isExpanded: true,
            decoration: _fieldDecoration(),
            style: TS.s(13, FontWeight.w400, C.ink),
            items: [
              for (final c in MockData.cities)
                DropdownMenuItem(value: c, child: Text(c)),
            ],
            onChanged: (c) => setState(() => _city = c ?? _city),
          ),
        ),
        _FormGroup(
          label: 'Jenis Olahraga Pertama',
          child: DropdownButtonFormField<Sport>(
            value: _sport,
            isExpanded: true,
            decoration: _fieldDecoration(),
            style: TS.s(13, FontWeight.w400, C.ink),
            items: [
              for (final s in Sport.values)
                DropdownMenuItem(value: s, child: Text(s.label)),
            ],
            onChanged: (s) => setState(() => _sport = s ?? _sport),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: AppButton(
                label: 'Batal',
                kind: BtnKind.outline,
                onTap: () => Navigator.of(context).pop(),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(child: AppButton(label: 'Tambahkan', onTap: _save)),
          ],
        ),
      ],
    );
  }
}

// ======================================================================
// Tutup darurat
// ======================================================================
Future<void> showEmergencyDialog(BuildContext context) {
  return showDialog<void>(
    context: context,
    barrierColor: _barrier(),
    builder: (ctx) => _ModalCard(
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Text(
            'Tutup Lapangan Darurat?',
            style: TS.s(15, FontWeight.w700, C.ink),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: Text(
            'Gunakan fitur ini jika hujan badai / mati lampu. Seluruh jadwal '
            'aktif cabang ini dibatalkan dan penyewa otomatis refund 100%.',
            style: TS.s(12.5, FontWeight.w400, C.inkSecondary, height: 1.45),
          ),
        ),
        Row(
          children: [
            Expanded(
              child: AppButton(
                label: 'Batal',
                kind: BtnKind.outline,
                onTap: () => Navigator.of(ctx).pop(),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: AppButton(
                label: 'Tutup Sekarang',
                onTap: () {
                  ctx.read<MerchantStore>().emergencyClose();
                  Navigator.of(ctx).pop();
                  showToast(
                    'Tutup darurat aktif untuk cabang ini. Penyewa terdampak refund 100%.',
                  );
                },
              ),
            ),
          ],
        ),
      ],
    ),
  );
}
