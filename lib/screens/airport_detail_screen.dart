import 'package:flutter/material.dart';

import '../models/airport.dart';
import '../services/airport_api_service.dart';
import '../theme/app_theme.dart';
import '../widgets/airport_photo.dart';

class AirportDetailScreen extends StatefulWidget {
  const AirportDetailScreen({
    super.key,
    required this.airport,
    this.apiService,
  });

  final Airport airport;
  final AirportApiService? apiService;

  @override
  State<AirportDetailScreen> createState() => _AirportDetailScreenState();
}

class _AirportDetailScreenState extends State<AirportDetailScreen> {
  late final AirportApiService _apiService;
  late final bool _ownsApiService;
  late Airport _airport;
  bool _isLoadingDetail = true;

  @override
  void initState() {
    super.initState();
    _airport = widget.airport;
    _ownsApiService = widget.apiService == null;
    _apiService = widget.apiService ?? AirportApiService();
    _loadDetail();
  }

  @override
  void dispose() {
    if (_ownsApiService) {
      _apiService.dispose();
    }
    super.dispose();
  }

  Future<void> _loadDetail() async {
    final detailed = await _apiService.fetchAirportDetail(_airport);
    if (!mounted) return;
    setState(() {
      _airport = detailed;
      _isLoadingDetail = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Kembali',
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(
            Icons.chevron_left_rounded,
            size: 30,
            color: AppColors.navy,
          ),
        ),
        title: const Text('Detail Bandara'),
      ),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AirportPhoto(
                iataCode: _airport.iataCode,
                width: double.infinity,
                height: 196,
                borderRadius: 18,
                iconSize: 78,
              ),
              const SizedBox(height: 20),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    _airport.iataCode,
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w700,
                      color: AppColors.blue,
                      height: 1.1,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEBF3FB),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      _airport.typeLabel,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.blue,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                _airport.name,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.navy,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  const Icon(
                    Icons.location_on_outlined,
                    size: 16,
                    color: AppColors.mutedText,
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      _airport.displayLocation,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: AppColors.mutedText,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Informasi Bandara',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: AppColors.navy,
                    ),
                  ),
                  if (_isLoadingDetail)
                    const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColors.blue,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.lightGray,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  children: [
                    _InfoRow(label: 'Kode bandara', value: _airport.iataCode),
                    const Divider(height: 1, color: Color(0xFFE2E8F0)),
                    _InfoRow(
                      label: 'Kode ICAO',
                      value: _airport.icaoCode ?? '-',
                    ),
                    const Divider(height: 1, color: Color(0xFFE2E8F0)),
                    _InfoRow(label: 'Negara', value: _airport.countryName),
                    const Divider(height: 1, color: Color(0xFFE2E8F0)),
                    _InfoRow(label: 'Kota', value: _airport.city),
                    const Divider(height: 1, color: Color(0xFFE2E8F0)),
                    _InfoRow(
                      label: 'Provinsi',
                      value:
                          _airport.regionName ??
                          (_isLoadingDetail ? 'Memuat...' : '-'),
                    ),
                    const Divider(height: 1, color: Color(0xFFE2E8F0)),
                    _InfoRow(label: 'Jenis bandara', value: _airport.typeLabel),
                    const Divider(height: 1, color: Color(0xFFE2E8F0)),
                    _InfoRow(
                      label: 'Elevasi',
                      value: _isLoadingDetail && _airport.elevationMeters == null
                          ? 'Memuat...'
                          : _airport.formattedElevation,
                    ),
                    const Divider(height: 1, color: Color(0xFFE2E8F0)),
                    _InfoRow(
                      label: 'Koordinat',
                      value: _airport.formattedCoordinates,
                    ),
                    if (_airport.operators.isNotEmpty) ...[
                      const Divider(height: 1, color: Color(0xFFE2E8F0)),
                      _InfoRow(
                        label: 'Operator',
                        value: _airport.formattedOperators,
                      ),
                    ],
                    if (_airport.openedYear != null) ...[
                      const Divider(height: 1, color: Color(0xFFE2E8F0)),
                      _InfoRow(
                        label: 'Beroperasi sejak',
                        value: '${_airport.openedYear}',
                      ),
                    ],
                    if (_airport.runwayCount != null) ...[
                      const Divider(height: 1, color: Color(0xFFE2E8F0)),
                      _InfoRow(
                        label: 'Landasan pacu',
                        value: _airport.formattedRunways,
                      ),
                    ],
                    if (_airport.passengerCount != null) ...[
                      const Divider(height: 1, color: Color(0xFFE2E8F0)),
                      _InfoRow(
                        label: 'Penumpang',
                        value: _airport.formattedPassengers,
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 124,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w400,
                color: AppColors.mutedText,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColors.navy,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
