class Airport {
  const Airport({
    required this.iataCode,
    required this.name,
    required this.city,
    required this.countryName,
    required this.size,
    required this.detailUrl,
    this.icaoCode,
    this.regionName,
    this.latitude,
    this.longitude,
    this.elevationMeters,
    this.openedYear,
    this.operators = const [],
    this.passengerCount,
    this.passengerPeriod,
    this.runwayCount,
    this.longestRunwayMeters,
  });

  final String iataCode;
  final String? icaoCode;
  final String name;
  final String city;
  final String? regionName;
  final String countryName;
  final String size;
  final String detailUrl;
  final double? latitude;
  final double? longitude;
  final int? elevationMeters;
  final int? openedYear;
  final List<String> operators;
  final int? passengerCount;
  final String? passengerPeriod;
  final int? runwayCount;
  final int? longestRunwayMeters;

  /// Label ukuran/jenis bandara dalam bahasa Indonesia.
  String get typeLabel {
    switch (size.toLowerCase()) {
      case 'large':
        return 'Bandara besar';
      case 'medium':
        return 'Bandara menengah';
      case 'small':
        return 'Bandara kecil';
      default:
        return 'Bandara';
    }
  }

  /// Prioritas pengurutan agar bandara besar tampil terlebih dahulu.
  int get sizePriority {
    switch (size.toLowerCase()) {
      case 'large':
        return 0;
      case 'medium':
        return 1;
      case 'small':
        return 2;
      default:
        return 3;
    }
  }

  String get displayLocation {
    final region = regionName?.trim();
    if (region != null &&
        region.isNotEmpty &&
        region.toLowerCase() != city.toLowerCase()) {
      return '$city, $region, $countryName';
    }
    return '$city, $countryName';
  }

  String get formattedElevation {
    if (elevationMeters == null) return '-';
    return '$elevationMeters mdpl';
  }

  String get formattedCoordinates {
    if (latitude == null || longitude == null) return '-';
    return '${latitude!.toStringAsFixed(4)}, ${longitude!.toStringAsFixed(4)}';
  }

  String get formattedPassengers {
    if (passengerCount == null) return '-';
    final countText = _formatNumber(passengerCount!);
    if (passengerPeriod != null && passengerPeriod!.isNotEmpty) {
      return '$countText ($passengerPeriod)';
    }
    return countText;
  }

  String get formattedRunways {
    if (runwayCount == null || runwayCount == 0) return '-';
    if (longestRunwayMeters != null && longestRunwayMeters! > 0) {
      return '$runwayCount landasan (maks. ${_formatNumber(longestRunwayMeters!)} m)';
    }
    return '$runwayCount landasan';
  }

  String get formattedOperators {
    if (operators.isEmpty) return '-';
    return operators.join(', ');
  }

  bool matchesQuery(String query) {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) return true;
    return name.toLowerCase().contains(normalized) ||
        iataCode.toLowerCase().contains(normalized) ||
        (icaoCode?.toLowerCase().contains(normalized) ?? false) ||
        city.toLowerCase().contains(normalized) ||
        (regionName?.toLowerCase().contains(normalized) ?? false);
  }

  Airport copyWith({
    String? icaoCode,
    String? name,
    String? city,
    String? regionName,
    String? countryName,
    String? size,
    double? latitude,
    double? longitude,
    int? elevationMeters,
    int? openedYear,
    List<String>? operators,
    int? passengerCount,
    String? passengerPeriod,
    int? runwayCount,
    int? longestRunwayMeters,
  }) {
    return Airport(
      iataCode: iataCode,
      icaoCode: icaoCode ?? this.icaoCode,
      name: name ?? this.name,
      city: city ?? this.city,
      regionName: regionName ?? this.regionName,
      countryName: countryName ?? this.countryName,
      size: size ?? this.size,
      detailUrl: detailUrl,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      elevationMeters: elevationMeters ?? this.elevationMeters,
      openedYear: openedYear ?? this.openedYear,
      operators: operators ?? this.operators,
      passengerCount: passengerCount ?? this.passengerCount,
      passengerPeriod: passengerPeriod ?? this.passengerPeriod,
      runwayCount: runwayCount ?? this.runwayCount,
      longestRunwayMeters: longestRunwayMeters ?? this.longestRunwayMeters,
    );
  }

  static String _formatNumber(int value) {
    final digits = value.toString();
    final buffer = StringBuffer();
    for (int i = 0; i < digits.length; i++) {
      final reverseIndex = digits.length - i;
      buffer.write(digits[i]);
      if (reverseIndex > 1 && reverseIndex % 3 == 1) {
        buffer.write('.');
      }
    }
    return buffer.toString();
  }
}
