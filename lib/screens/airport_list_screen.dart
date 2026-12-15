import 'package:flutter/material.dart';

import '../models/airport.dart';
import '../services/airport_api_service.dart';
import '../theme/app_theme.dart';
import '../widgets/airport_photo.dart';
import 'about_screen.dart';
import 'airport_detail_screen.dart';
import 'welcome_screen.dart';

enum _AirportFilter {
  all('Semua'),
  large('Bandara besar'),
  medium('Bandara menengah'),
  small('Bandara kecil');

  const _AirportFilter(this.label);

  final String label;

  bool matches(Airport airport) {
    switch (this) {
      case _AirportFilter.all:
        return true;
      case _AirportFilter.large:
        return airport.size == 'large';
      case _AirportFilter.medium:
        return airport.size == 'medium';
      case _AirportFilter.small:
        return airport.size == 'small';
    }
  }
}

class AirportListScreen extends StatefulWidget {
  const AirportListScreen({super.key, this.apiService});

  final AirportApiService? apiService;

  @override
  State<AirportListScreen> createState() => _AirportListScreenState();
}

class _AirportListScreenState extends State<AirportListScreen> {
  late final AirportApiService _apiService;
  late final bool _ownsApiService;
  final TextEditingController _searchController = TextEditingController();

  List<Airport> _allAirports = const [];
  String _query = '';
  _AirportFilter _selectedFilter = _AirportFilter.all;
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _ownsApiService = widget.apiService == null;
    _apiService = widget.apiService ?? AirportApiService();
    _loadAirports();
  }

  @override
  void dispose() {
    _searchController.dispose();
    if (_ownsApiService) {
      _apiService.dispose();
    }
    super.dispose();
  }

  Future<void> _loadAirports() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final airports = await _apiService.fetchIndonesianAirports();
      if (!mounted) return;
      setState(() {
        _allAirports = airports;
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _errorMessage = error.toString();
        _isLoading = false;
      });
    }
  }

  List<Airport> get _filteredAirports {
    return _allAirports.where((airport) {
      return _selectedFilter.matches(airport) && airport.matchesQuery(_query);
    }).toList();
  }

  int get _largeAirportCount =>
      _allAirports.where((a) => a.size == 'large').length;

  int get _cityCount => _allAirports
      .map((a) => a.city)
      .where((city) => city.isNotEmpty && city != '-')
      .toSet()
      .length;

  void _openDetail(Airport airport) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) =>
            AirportDetailScreen(airport: airport, apiService: _apiService),
      ),
    );
  }

  void _openAbout() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const AboutScreen()),
    );
  }

  void _backToWelcome() {
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    } else {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(
          builder: (_) => WelcomeScreen(apiService: widget.apiService),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredAirports;

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          color: AppColors.blue,
          onRefresh: _loadAirports,
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                sliver: SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          IconButton(
                            tooltip: 'Kembali ke Halaman Depan',
                            onPressed: _backToWelcome,
                            style: IconButton.styleFrom(
                              backgroundColor: AppColors.lightGray,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            icon: const Icon(
                              Icons.chevron_left_rounded,
                              size: 24,
                              color: AppColors.navy,
                            ),
                          ),
                          const SizedBox(width: 10),
                          const Expanded(
                            child: Text(
                              'Daftar Bandara Indonesia',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 19,
                                fontWeight: FontWeight.w700,
                                color: AppColors.navy,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          IconButton(
                            tooltip: 'Tentang Aplikasi',
                            onPressed: _openAbout,
                            style: IconButton.styleFrom(
                              backgroundColor: AppColors.lightGray,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            icon: const Icon(
                              Icons.info_outline_rounded,
                              size: 20,
                              color: AppColors.navy,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      _buildHeroCard(),
                      const SizedBox(height: 16),
                      _buildSearchField(),
                      const SizedBox(height: 12),
                      _buildFilterChips(),
                      const SizedBox(height: 18),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Daftar Bandara',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                              color: AppColors.navy,
                            ),
                          ),
                          if (!_isLoading && _errorMessage == null)
                            Text(
                              '${filtered.length} bandara',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: AppColors.mutedText,
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ),
              if (_isLoading)
                const SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: Padding(
                      padding: EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CircularProgressIndicator(color: AppColors.blue),
                          SizedBox(height: 14),
                          Text(
                            'Memuat daftar bandara...',
                            style: TextStyle(
                              fontSize: 14,
                              color: AppColors.mutedText,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              else if (_errorMessage != null)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: _buildErrorState(),
                )
              else if (filtered.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: _buildEmptyState(),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                  sliver: SliverList.separated(
                    itemCount: filtered.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final airport = filtered[index];
                      return _AirportListItem(
                        airport: airport,
                        onTap: () => _openDetail(airport),
                      );
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeroCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.navy,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AirportPhoto(
            iataCode: 'DPS',
            width: double.infinity,
            height: 92,
            borderRadius: 14,
            iconSize: 42,
          ),
          const SizedBox(height: 12),
          const Text(
            'Kenali berbagai bandara',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: AppColors.white,
            ),
          ),
          const SizedBox(height: 2),
          const Text(
            'di seluruh Indonesia.',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w400,
              color: Color(0xFFD6E2F0),
            ),
          ),
          if (!_isLoading &&
              _errorMessage == null &&
              _allAirports.isNotEmpty) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                _HeroStatBadge(
                  value: '${_allAirports.length}',
                  label: 'Bandara',
                ),
                const SizedBox(width: 8),
                _HeroStatBadge(
                  value: '$_largeAirportCount',
                  label: 'Besar',
                ),
                const SizedBox(width: 8),
                _HeroStatBadge(
                  value: '$_cityCount',
                  label: 'Kota',
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSearchField() {
    return TextField(
      controller: _searchController,
      onChanged: (value) {
        setState(() {
          _query = value;
        });
      },
      textInputAction: TextInputAction.search,
      style: const TextStyle(fontSize: 14, color: AppColors.navy),
      decoration: InputDecoration(
        hintText: 'Cari nama, kode IATA, atau kota',
        hintStyle: const TextStyle(fontSize: 14, color: AppColors.mutedText),
        prefixIcon: const Icon(
          Icons.search_rounded,
          size: 20,
          color: AppColors.mutedText,
        ),
        filled: true,
        fillColor: AppColors.lightGray,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        suffixIcon: _query.isNotEmpty
            ? IconButton(
                tooltip: 'Hapus pencarian',
                onPressed: () {
                  _searchController.clear();
                  setState(() {
                    _query = '';
                  });
                },
                icon: const Icon(
                  Icons.close_rounded,
                  size: 20,
                  color: AppColors.mutedText,
                ),
              )
            : null,
      ),
    );
  }

  Widget _buildFilterChips() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final filter in _AirportFilter.values) ...[
            ChoiceChip(
              label: Text(filter.label),
              selected: _selectedFilter == filter,
              onSelected: (_) {
                setState(() {
                  _selectedFilter = filter;
                });
              },
              showCheckmark: false,
              selectedColor: AppColors.navy,
              backgroundColor: AppColors.lightGray,
              side: BorderSide.none,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              labelStyle: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: _selectedFilter == filter
                    ? AppColors.white
                    : AppColors.navy,
              ),
            ),
            if (filter != _AirportFilter.values.last) const SizedBox(width: 8),
          ],
        ],
      ),
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.wifi_off_rounded,
              size: 48,
              color: AppColors.mutedText,
            ),
            const SizedBox(height: 12),
            Text(
              _errorMessage ?? 'Gagal memuat data bandara.',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, color: AppColors.mutedText),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _loadAirports,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.navy,
                foregroundColor: AppColors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
              ),
              child: const Text('Coba Lagi'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.search_off_rounded,
              size: 48,
              color: AppColors.mutedText,
            ),
            const SizedBox(height: 12),
            const Text(
              'Bandara tidak ditemukan',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: AppColors.navy,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Coba cari dengan nama bandara, kode IATA, atau ubah filter kategori.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: AppColors.mutedText),
            ),
            if (_selectedFilter != _AirportFilter.all || _query.isNotEmpty) ...[
              const SizedBox(height: 14),
              TextButton(
                onPressed: () {
                  _searchController.clear();
                  setState(() {
                    _query = '';
                    _selectedFilter = _AirportFilter.all;
                  });
                },
                style: TextButton.styleFrom(foregroundColor: AppColors.blue),
                child: const Text('Reset Pencarian & Filter'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _HeroStatBadge extends StatelessWidget {
  const _HeroStatBadge({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: const Color(0xFF1A3C60),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: AppColors.white,
                height: 1.1,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(
                fontSize: 11,
                color: Color(0xFFD6E2F0),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AirportListItem extends StatelessWidget {
  const _AirportListItem({required this.airport, required this.onTap});

  final Airport airport;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFFE8EEF5)),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              AirportPhoto(
                iataCode: airport.iataCode,
                width: 56,
                height: 56,
                borderRadius: 12,
                iconSize: 26,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      airport.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppColors.navy,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 7,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFEBF3FB),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            airport.iataCode,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: AppColors.blue,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            airport.city,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: AppColors.mutedText,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              const Icon(
                Icons.chevron_right_rounded,
                size: 22,
                color: AppColors.navy,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
