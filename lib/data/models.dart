enum Sport { padel, futsal, miniSoccer }

extension SportX on Sport {
  String get label {
    switch (this) {
      case Sport.padel:
        return 'Padel';
      case Sport.futsal:
        return 'Futsal';
      case Sport.miniSoccer:
        return 'Mini Soccer';
    }
  }

  /// Komisi platform (%) per jenis olahraga.
  int get commission {
    switch (this) {
      case Sport.padel:
        return 6;
      case Sport.futsal:
        return 5;
      case Sport.miniSoccer:
        return 5;
    }
  }
}

class Court {
  Court({
    required this.id,
    required this.sport,
    required this.name,
    required this.surface,
    required this.basePrice,
  });

  final String id;
  final Sport sport;
  final String name;
  final String surface;
  final int basePrice;
}

class Venue {
  Venue({
    required this.id,
    required this.merchantId,
    required this.name,
    required this.sports,
    required this.city,
    required this.address,
    required this.courts,
  });

  final String id;
  final String merchantId;
  final String name;
  final List<Sport> sports;
  final String city;
  final String address;
  final List<Court> courts;
}

enum SlotStatus { available, hold, booked, walkin }

class SlotInfo {
  const SlotInfo(this.status, [this.by = '']);

  final SlotStatus status;
  final String by;
}

class SlotTemplate {
  const SlotTemplate(this.time, this.tier, this.mult);

  final String time;
  final String tier;
  final double mult;
}

class DateOption {
  const DateOption(this.id, this.day, this.label);

  final String id;
  final String day;
  final String label;
}

class RefundRequest {
  RefundRequest({
    required this.id,
    required this.customer,
    required this.venueName,
    required this.court,
    required this.schedule,
    required this.hoursBefore,
    required this.paidAmount,
    required this.refundPercent,
    required this.refundAmount,
    required this.reason,
    required this.status,
  });

  final String id;
  final String customer;
  final String venueName;
  final String court;
  final String schedule;
  final int hoursBefore;
  final int paidAmount;
  final int refundPercent;
  final int refundAmount;
  final String reason;

  /// 'UNDER_REVIEW' | 'APPROVED' | 'REJECTED'
  String status;
}

class BookingRecord {
  const BookingRecord({
    required this.id,
    required this.venueName,
    required this.courtName,
    required this.slots,
    required this.status,
  });

  final String id;
  final String venueName;
  final String courtName;
  final List<String> slots;
  final String status;
}
