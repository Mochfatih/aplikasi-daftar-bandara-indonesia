import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../models/airport.dart';

class AirportApiException implements Exception {
  const AirportApiException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// Layanan API menggunakan AirportMiles API (https://airportmiles.com/api),
/// yang terdaftar di https://github.com/public-apis/public-apis (Transportation).
class AirportApiService {
  AirportApiService({http.Client? client}) : _client = client ?? http.Client();

  static const String _indonesiaUrl =
      'https://airportmiles.com/api/v1/countries/indonesia.json';
  static const Duration _timeout = Duration(seconds: 15);

  final http.Client _client;

  /// Mengambil daftar seluruh bandara Indonesia berkode IATA.
  Future<List<Airport>> fetchIndonesianAirports() async {
    try {
      final response = await _client
          .get(
            Uri.parse(_indonesiaUrl),
            headers: const {'Accept': 'application/json'},
          )
          .timeout(_timeout);

      if (response.statusCode != 200) {
        throw AirportApiException(
          'Gagal memuat data bandara (kode status ${response.statusCode}).',
        );
      }

      final Map<String, dynamic> body =
          jsonDecode(response.body) as Map<String, dynamic>;
      final Map<String, dynamic>? countryMap =
          body['country'] as Map<String, dynamic>?;
      final countryName =
          (countryMap?['name'] as String?)?.trim() ?? 'Indonesia';

      final List<dynamic> rawAirports =
          (body['airports'] as List<dynamic>?) ?? const [];
      final List<Airport> airports = [];

      for (final item in rawAirports) {
        if (item is! Map<String, dynamic>) continue;
        final iata = (item['iata'] as String?)?.trim().toUpperCase() ?? '';
        if (iata.isEmpty) continue;

        final icaoRaw = (item['icao'] as String?)?.trim();
        final passengers = item['passengers'] as Map<String, dynamic>?;
        final detailUrl =
            (item['self'] as String?)?.trim() ??
            'https://airportmiles.com/api/v1/airports/${iata.toLowerCase()}.json';

        airports.add(
          Airport(
            iataCode: iata,
            icaoCode: (icaoRaw != null && icaoRaw.isNotEmpty)
                ? icaoRaw.toUpperCase()
                : null,
            name: (item['name'] as String?)?.trim() ?? iata,
            city: (item['city'] as String?)?.trim() ?? '-',
            countryName: countryName,
            size: (item['size'] as String?)?.trim().toLowerCase() ?? 'small',
            detailUrl: detailUrl,
            latitude: (item['latitude'] as num?)?.toDouble(),
            longitude: (item['longitude'] as num?)?.toDouble(),
            passengerCount: (passengers?['count'] as num?)?.toInt(),
            passengerPeriod: (passengers?['period'] as String?)?.trim(),
          ),
        );
      }

      airports.sort((a, b) {
        final sizeCompare = a.sizePriority.compareTo(b.sizePriority);
        if (sizeCompare != 0) return sizeCompare;
        return a.name.toLowerCase().compareTo(b.name.toLowerCase());
      });

      return airports;
    } on SocketException {
      throw const AirportApiException(
        'Tidak dapat terhubung ke internet. Periksa koneksi Anda lalu coba lagi.',
      );
    } on TimeoutException {
      throw const AirportApiException(
        'Koneksi ke server terlalu lama. Silakan coba lagi.',
      );
    } on AirportApiException {
      rethrow;
    } catch (_) {
      throw const AirportApiException(
        'Terjadi kesalahan saat memproses data bandara.',
      );
    }
  }

  /// Mengambil informasi detail tambahan untuk satu bandara berdasarkan URL detailnya.
  Future<Airport> fetchAirportDetail(Airport baseAirport) async {
    try {
      final response = await _client
          .get(
            Uri.parse(baseAirport.detailUrl),
            headers: const {'Accept': 'application/json'},
          )
          .timeout(_timeout);

      if (response.statusCode != 200) {
        return baseAirport;
      }

      final Map<String, dynamic> body =
          jsonDecode(response.body) as Map<String, dynamic>;
      final Map<String, dynamic>? detail =
          body['airport'] as Map<String, dynamic>?;
      if (detail == null) return baseAirport;

      final countryMap = detail['country'] as Map<String, dynamic>?;
      final rawOperators = (detail['operator'] as List<dynamic>?) ?? const [];
      final operators = rawOperators
          .whereType<String>()
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty)
          .toList();

      final rawRunways = (detail['runways'] as List<dynamic>?) ?? const [];
      int? longestRunway;
      for (final runway in rawRunways) {
        if (runway is! Map<String, dynamic>) continue;
        final length = (runway['lengthM'] as num?)?.toInt();
        if (length != null && (longestRunway == null || length > longestRunway)) {
          longestRunway = length;
        }
      }

      final passengers = detail['passengers'] as Map<String, dynamic>?;

      return baseAirport.copyWith(
        icaoCode: (detail['icao'] as String?)?.trim().toUpperCase(),
        name: (detail['name'] as String?)?.trim(),
        city: (detail['city'] as String?)?.trim(),
        regionName: (detail['region'] as String?)?.trim(),
        countryName: (countryMap?['name'] as String?)?.trim(),
        size: (detail['size'] as String?)?.trim().toLowerCase(),
        latitude: (detail['latitude'] as num?)?.toDouble(),
        longitude: (detail['longitude'] as num?)?.toDouble(),
        elevationMeters: (detail['elevationM'] as num?)?.toInt(),
        openedYear: (detail['opened'] as num?)?.toInt(),
        operators: operators,
        passengerCount: (passengers?['count'] as num?)?.toInt(),
        passengerPeriod: (passengers?['period'] as String?)?.trim(),
        runwayCount: rawRunways.isEmpty ? null : rawRunways.length,
        longestRunwayMeters: longestRunway,
      );
    } catch (_) {
      // Jika detail tambahan gagal dimuat, tetap tampilkan data dasar bandara.
      return baseAirport;
    }
  }

  void dispose() {
    _client.close();
  }
}
