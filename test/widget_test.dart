import 'dart:convert';

import 'package:bandara_indonesia/main.dart';
import 'package:bandara_indonesia/services/airport_api_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

http.Client _createMockClient() {
  return MockClient((request) async {
    final path = request.url.path;

    if (path.endsWith('/countries/indonesia.json')) {
      final payload = {
        'country': {'code': 'ID', 'name': 'Indonesia'},
        'airports': [
          {
            'iata': 'SUB',
            'icao': 'WARR',
            'name': 'Juanda International Airport',
            'city': 'Surabaya',
            'country': 'ID',
            'latitude': -7.3798,
            'longitude': 112.787,
            'self': 'https://airportmiles.com/api/v1/airports/sub.json',
            'size': 'large',
            'passengers': {'count': 20951063, 'period': '2018'},
          },
          {
            'iata': 'MLG',
            'icao': 'WARA',
            'name': 'Abdul Rachman Saleh Airport',
            'city': 'Malang',
            'country': 'ID',
            'latitude': -7.9266,
            'longitude': 112.7145,
            'self': 'https://airportmiles.com/api/v1/airports/mlg.json',
            'size': 'medium',
            'passengers': null,
          },
        ],
      };

      return http.Response(
        jsonEncode(payload),
        200,
        headers: {'content-type': 'application/json'},
      );
    }

    if (path.endsWith('/airports/sub.json')) {
      final payload = {
        'airport': {
          'iata': 'SUB',
          'icao': 'WARR',
          'name': 'Juanda International Airport',
          'city': 'Surabaya',
          'country': {'code': 'ID', 'name': 'Indonesia'},
          'region': 'Jawa Timur',
          'latitude': -7.3798,
          'longitude': 112.787,
          'elevationM': 3,
          'size': 'large',
          'opened': 1964,
          'operator': ['InJourney Airports'],
          'runways': [
            {'ids': '10/28', 'lengthM': 3000, 'widthM': 45},
          ],
          'passengers': {'count': 20951063, 'period': '2018'},
        },
      };

      return http.Response(
        jsonEncode(payload),
        200,
        headers: {'content-type': 'application/json'},
      );
    }

    return http.Response('Not Found', 404);
  });
}

void main() {
  test('AirportApiService mengambil daftar & detail dari AirportMiles', () async {
    final service = AirportApiService(client: _createMockClient());
    final airports = await service.fetchIndonesianAirports();

    expect(airports.length, 2);
    expect(airports.first.iataCode, 'SUB');
    expect(airports.first.city, 'Surabaya');
    expect(airports.first.typeLabel, 'Bandara besar');

    final detailed = await service.fetchAirportDetail(airports.first);
    expect(detailed.regionName, 'Jawa Timur');
    expect(detailed.formattedElevation, '3 mdpl');
    expect(detailed.openedYear, 1964);
    expect(detailed.formattedOperators, 'InJourney Airports');
    expect(detailed.formattedRunways, '1 landasan (maks. 3.000 m)');
    expect(detailed.formattedPassengers, '20.951.063 (2018)');
  });

  testWidgets('Alur lengkap: welcome -> tentang -> daftar -> filter/cari -> detail', (
    WidgetTester tester,
  ) async {
    final service = AirportApiService(client: _createMockClient());

    await tester.pumpWidget(BandaraIndonesiaApp(apiService: service));
    await tester.pumpAndSettle();

    // 1. Halaman depan (Welcome)
    expect(find.text('Daftar Bandara Indonesia'), findsOneWidget);
    expect(find.text('Mulai Jelajahi'), findsOneWidget);

    // 2. Halaman Tentang
    await tester.ensureVisible(find.text('Tentang Aplikasi & Tim'));
    await tester.tap(find.text('Tentang Aplikasi & Tim'));
    await tester.pumpAndSettle();

    expect(find.text('AirportMiles API'), findsOneWidget);
    expect(find.text('Tim Pengembang'), findsOneWidget);

    await tester.tap(find.byTooltip('Kembali'));
    await tester.pumpAndSettle();

    // 3. Halaman Daftar Bandara
    await tester.ensureVisible(find.text('Mulai Jelajahi'));
    await tester.tap(find.text('Mulai Jelajahi'));
    await tester.pumpAndSettle();

    expect(find.text('Juanda International Airport'), findsOneWidget);
    expect(find.text('Abdul Rachman Saleh Airport'), findsOneWidget);

    // 4. Filter Bandara menengah
    await tester.tap(find.text('Bandara menengah'));
    await tester.pumpAndSettle();

    expect(find.text('Abdul Rachman Saleh Airport'), findsOneWidget);
    expect(find.text('Juanda International Airport'), findsNothing);

    // Reset filter lalu cari SUB
    await tester.tap(find.text('Semua'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'SUB');
    await tester.pumpAndSettle();

    expect(find.text('Juanda International Airport'), findsOneWidget);
    expect(find.text('Abdul Rachman Saleh Airport'), findsNothing);

    // 5. Buka halaman Detail Bandara (memuat detail dari AirportMiles)
    await tester.tap(find.text('Juanda International Airport'));
    await tester.pumpAndSettle();

    expect(find.text('Detail Bandara'), findsOneWidget);
    expect(find.text('WARR'), findsOneWidget);
    expect(find.text('Surabaya'), findsOneWidget);
    expect(find.text('Jawa Timur'), findsOneWidget);
    expect(find.text('3 mdpl'), findsOneWidget);
    expect(find.text('InJourney Airports'), findsOneWidget);
    expect(find.text('1964'), findsOneWidget);

    await tester.tap(find.byTooltip('Kembali'));
    await tester.pumpAndSettle();

    expect(find.text('Daftar Bandara Indonesia'), findsOneWidget);

    // 6. Kembali ke Halaman Depan dari Halaman Daftar
    await tester.tap(find.byTooltip('Kembali ke Halaman Depan'));
    await tester.pumpAndSettle();

    expect(find.text('Mulai Jelajahi'), findsOneWidget);
  });
}
