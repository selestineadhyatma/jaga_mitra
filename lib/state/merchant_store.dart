import 'package:flutter/foundation.dart';

import '../data/mock_data.dart';
import '../data/models.dart';

class VenueStats {
  const VenueStats({
    required this.booked,
    required this.hold,
    required this.walkin,
    required this.refundPending,
  });

  final int booked;
  final int hold;
  final int walkin;
  final int refundPending;
}

/// State aplikasi mitra — padanan `state.merchant*` di mockup-webview/js/app.js.
class MerchantStore extends ChangeNotifier {
  final String merchantId = 'm1';

  /// 0 = Toko, 1 = Jadwal, 2 = Refund, 3 = Keuangan
  int tab = 0;

  final List<Venue> venues = MockData.venues();
  String venueId = 'v1';
  Sport _sport = Sport.padel;
  String courtId = 'c1';
  String dateId = '2026-12-05';

  final Map<String, bool> venueOpen = {'v1': true, 'v2': true};

  int walletAvailable = 8450000;
  int escrow = 2300000;
  int walkinRevenue = 2300000;

  final List<RefundRequest> refunds = MockData.refunds();
  final Set<String> checkedIn = {};
  final Map<String, SlotInfo> slots = MockData.initialSlots();
  final List<BookingRecord> bookings = MockData.bookings();

  // ------------------------------------------------------------ getters

  List<Venue> get myVenues =>
      venues.where((v) => v.merchantId == merchantId).toList();

  Venue get venue {
    final list = myVenues;
    return list.firstWhere((v) => v.id == venueId, orElse: () => list.first);
  }

  bool isOpen(Venue v) => venueOpen[v.id] != false;

  Sport get sport {
    final v = venue;
    if (!v.sports.contains(_sport)) _sport = v.sports.first;
    return _sport;
  }

  List<Court> get sportCourts =>
      venue.courts.where((c) => c.sport == sport).toList();

  Court? get court {
    final list = sportCourts;
    if (list.isEmpty) return null;
    final c = list.firstWhere((x) => x.id == courtId, orElse: () => list.first);
    courtId = c.id;
    return c;
  }

  int get pendingRefunds =>
      refunds.where((r) => r.status == 'UNDER_REVIEW').length;

  List<BookingRecord> get confirmedBookings =>
      bookings.where((b) => b.status == 'CONFIRMED').toList();

  // -------------------------------------------------------------- slots

  String slotKey(String courtId, String dateId, String time) =>
      '$courtId|$dateId|$time';

  SlotInfo slotInfo(String courtId, String dateId, String time) =>
      slots[slotKey(courtId, dateId, time)] ??
      const SlotInfo(SlotStatus.available);

  /// Harga slot: base × pengali jam × (akhir pekan +10%), dibulatkan ke Rp5.000.
  int slotPrice(Court c, String dateId, double mult) {
    final isWeekend = dateId == '2026-12-05' || dateId == '2026-12-06';
    final weekendFactor = isWeekend ? 1.1 : 1.0;
    return ((c.basePrice * mult * weekendFactor) / 5000).round() * 5000;
  }

  VenueStats statsFor(Venue v) {
    var booked = 0;
    var hold = 0;
    var walkin = 0;
    for (final c in v.courts) {
      for (final t in MockData.slotTemplates) {
        switch (slotInfo(c.id, '2026-12-05', t.time).status) {
          case SlotStatus.booked:
            booked++;
            break;
          case SlotStatus.hold:
            hold++;
            break;
          case SlotStatus.walkin:
            walkin++;
            break;
          case SlotStatus.available:
            break;
        }
      }
    }
    return VenueStats(
      booked: booked,
      hold: hold,
      walkin: walkin,
      refundPending: pendingRefunds,
    );
  }

  // ------------------------------------------------------------ actions

  void setTab(int i) {
    tab = i;
    notifyListeners();
  }

  /// Pilih cabang (dialog "Pilih Lokasi Cabang" & tombol "Kelola").
  void selectVenue(String id) {
    venueId = id;
    final v = venue;
    _sport = v.sports.first;
    courtId = v.courts.first.id;
    notifyListeners();
  }

  void setSport(Sport s) {
    _sport = s;
    final first = venue.courts.where((c) => c.sport == s);
    if (first.isNotEmpty) courtId = first.first.id;
    notifyListeners();
  }

  void setCourt(String id) {
    courtId = id;
    notifyListeners();
  }

  void setDate(String id) {
    dateId = id;
    notifyListeners();
  }

  void blockWalkIn(String time) {
    final c = court;
    if (c == null) return;
    slots[slotKey(c.id, dateId, time)] =
        const SlotInfo(SlotStatus.walkin, 'Tamu Walk-In (Kasir)');
    notifyListeners();
  }

  void unblockWalkIn(String time) {
    final c = court;
    if (c == null) return;
    slots.remove(slotKey(c.id, dateId, time));
    notifyListeners();
  }

  void addCourt({
    required String venueId,
    required Sport sport,
    required String name,
    required int basePrice,
  }) {
    final v = venues.firstWhere((x) => x.id == venueId);
    if (!v.sports.contains(sport)) v.sports.add(sport);
    v.courts.add(Court(
      id: 'c${DateTime.now().millisecondsSinceEpoch}',
      sport: sport,
      name: name,
      surface: 'Standard Pro',
      basePrice: basePrice,
    ));
    notifyListeners();
  }

  void addVenue({
    required String name,
    required String city,
    required Sport sport,
  }) {
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final id = 'v$stamp';
    venues.add(Venue(
      id: id,
      merchantId: merchantId,
      name: name,
      sports: [sport],
      city: city,
      address: 'Lokasi Cabang Baru, $city',
      courts: [
        Court(
          id: 'c$stamp',
          sport: sport,
          name: '${sport.label} Court 1',
          surface: 'Pro Surface',
          basePrice: sport == Sport.miniSoccer ? 400000 : 150000,
        ),
      ],
    ));
    venueOpen[id] = true;
    venueId = id;
    notifyListeners();
  }

  void emergencyClose() {
    venueOpen[venueId] = false;
    notifyListeners();
  }

  /// Mengembalikan pesan toast.
  String withdraw() {
    if (walletAvailable <= 0) return 'Saldo siap tarik kosong.';
    final msg =
        'Pencairan ${rupiah(walletAvailable)} dikirim ke rekening BCA Mitra.';
    walletAvailable = 0;
    notifyListeners();
    return msg;
  }

  RefundRequest? decideRefund(String id, {required bool approve}) {
    final idx = refunds.indexWhere((r) => r.id == id);
    if (idx < 0) return null;
    refunds[idx].status = approve ? 'APPROVED' : 'REJECTED';
    notifyListeners();
    return refunds[idx];
  }

  void checkIn(String bookingId) {
    checkedIn.add(bookingId);
    notifyListeners();
  }
}

/// Format rupiah gaya id-ID: Rp8.450.000
String rupiah(num value) {
  final n = value.round();
  final digits = n.abs().toString();
  final buf = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) buf.write('.');
    buf.write(digits[i]);
  }
  return 'Rp${n < 0 ? '-' : ''}$buf';
}
