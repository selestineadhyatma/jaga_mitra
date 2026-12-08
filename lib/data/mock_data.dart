import 'models.dart';

/// Data contoh — disalin dari mockup-webview/js/data.js (hanya bagian mitra m1).
class MockData {
  MockData._();

  static const cities = ['Jakarta Selatan', 'Tangerang', 'Bandung'];

  static const dates = <DateOption>[
    DateOption('2026-12-04', 'Jum', '4 Des'),
    DateOption('2026-12-05', 'Sab', '5 Des'),
    DateOption('2026-12-06', 'Min', '6 Des'),
    DateOption('2026-12-07', 'Sen', '7 Des'),
    DateOption('2026-12-08', 'Sel', '8 Des'),
    DateOption('2026-12-09', 'Rab', '9 Des'),
    DateOption('2026-12-10', 'Kam', '10 Des'),
  ];

  static const slotTemplates = <SlotTemplate>[
    SlotTemplate('08:00 - 09:00', 'Pagi', 1.0),
    SlotTemplate('09:00 - 10:00', 'Pagi', 1.0),
    SlotTemplate('16:00 - 17:00', 'Normal', 1.2),
    SlotTemplate('17:00 - 18:00', 'Jam Sibuk', 1.5),
    SlotTemplate('18:00 - 19:00', 'Jam Sibuk', 1.65),
    SlotTemplate('19:00 - 20:00', 'Jam Sibuk', 1.65),
    SlotTemplate('20:00 - 21:00', 'Jam Sibuk', 1.65),
    SlotTemplate('21:00 - 22:00', 'Malam', 1.4),
  ];

  /// Venue milik mitra "m1" (PT Arena Sport Nusantara, 2 lokasi).
  static List<Venue> venues() => [
        Venue(
          id: 'v1',
          merchantId: 'm1',
          name: 'Kemang Sport Hub',
          sports: [Sport.padel, Sport.futsal],
          city: 'Jakarta Selatan',
          address: 'Jl. Kemang Timur No. 28, Jakarta Selatan',
          courts: [
            Court(
              id: 'c1',
              sport: Sport.padel,
              name: 'Court 1 (Indoor AC)',
              surface: 'WPT Blue Turf',
              basePrice: 150000,
            ),
            Court(
              id: 'c2',
              sport: Sport.padel,
              name: 'Court 2 (Panoramic Glass)',
              surface: 'WPT Blue Turf',
              basePrice: 160000,
            ),
            Court(
              id: 'c3',
              sport: Sport.futsal,
              name: 'Lapangan Vinyl 1',
              surface: 'Interlock Vinyl',
              basePrice: 120000,
            ),
            Court(
              id: 'c4',
              sport: Sport.futsal,
              name: 'Lapangan Vinyl 2',
              surface: 'Interlock Vinyl',
              basePrice: 120000,
            ),
          ],
        ),
        Venue(
          id: 'v2',
          merchantId: 'm1',
          name: 'BSD Arena Complex',
          sports: [Sport.padel, Sport.miniSoccer],
          city: 'Tangerang',
          address: 'Jl. BSD Boulevard Barat, Tangerang',
          courts: [
            Court(
              id: 'c5',
              sport: Sport.padel,
              name: 'Court A (Outdoor Canopy)',
              surface: 'WPT Blue Turf',
              basePrice: 160000,
            ),
            Court(
              id: 'c6',
              sport: Sport.miniSoccer,
              name: 'Main Pitch 7v7 FIFA',
              surface: 'Artificial Turf FIFA',
              basePrice: 450000,
            ),
          ],
        ),
      ];

  /// Kunci: `courtId|dateId|time`.
  static Map<String, SlotInfo> initialSlots() => {
        'c1|2026-12-05|18:00 - 19:00':
            const SlotInfo(SlotStatus.hold, 'Menunggu QRIS (12m)'),
        'c1|2026-12-05|20:00 - 21:00':
            const SlotInfo(SlotStatus.booked, 'Andi Pratama (App Online)'),
        'c1|2026-12-05|21:00 - 22:00':
            const SlotInfo(SlotStatus.walkin, 'Pak Hendra (Walk-In Kasir)'),
        'c3|2026-12-05|19:00 - 20:00':
            const SlotInfo(SlotStatus.booked, 'Komunitas Futsal Kemang'),
      };

  static List<RefundRequest> refunds() => [
        RefundRequest(
          id: 'RFD-9025',
          customer: 'Rina Wijaya',
          venueName: 'Kemang Sport Hub',
          court: 'Court 2 (Panoramic Glass)',
          schedule: 'Min, 6 Des, 18:00 - 19:00',
          hoursBefore: 18,
          paidAmount: 250000,
          refundPercent: 50,
          refundAmount: 125000,
          reason: 'Anggota tim cedera mendadak saat latihan',
          status: 'UNDER_REVIEW',
        ),
      ];

  static List<BookingRecord> bookings() => const [
        BookingRecord(
          id: 'INV-20261205-0084',
          venueName: 'Pancoran Sport Center',
          courtName: 'Lapangan A (7v7 FIFA)',
          slots: ['19:00 - 20:00'],
          status: 'CONFIRMED',
        ),
      ];
}
