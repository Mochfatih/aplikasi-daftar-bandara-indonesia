import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class _TeamMember {
  const _TeamMember({
    required this.name,
    required this.nim,
    required this.role,
  });

  final String name;
  final String nim;
  final String role;
}

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  // Sesuaikan nama dan NIM anggota kelompok Anda di sini.
  static const List<_TeamMember> _teamMembers = [
    _TeamMember(
      name: 'Anggota 1',
      nim: 'NIM 00000001',
      role: 'Halaman Depan & Tema UI',
    ),
    _TeamMember(
      name: 'Anggota 2',
      nim: 'NIM 00000002',
      role: 'Integrasi AirportMiles API',
    ),
    _TeamMember(
      name: 'Anggota 3',
      nim: 'NIM 00000003',
      role: 'Halaman Daftar & Pencarian',
    ),
    _TeamMember(
      name: 'Anggota 4',
      nim: 'NIM 00000004',
      role: 'Halaman Detail Bandara',
    ),
    _TeamMember(
      name: 'Anggota 5',
      nim: 'NIM 00000005',
      role: 'Pengujian & Dokumentasi',
    ),
  ];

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
        title: const Text('Tentang Aplikasi'),
      ),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildAppHeaderCard(),
              const SizedBox(height: 22),
              const Text(
                'Sumber Data API',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppColors.navy,
                ),
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.lightGray,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _KeyValueRow(label: 'Nama API', value: 'AirportMiles API'),
                    SizedBox(height: 10),
                    _KeyValueRow(
                      label: 'URL Sumber',
                      value: 'https://airportmiles.com/api',
                    ),
                    SizedBox(height: 10),
                    _KeyValueRow(
                      label: 'Daftar Referensi',
                      value: 'public-apis/public-apis (Transportation)',
                    ),
                    SizedBox(height: 10),
                    _KeyValueRow(
                      label: 'Cakupan Data',
                      value: 'Bandara di Indonesia berkode IATA',
                    ),
                    SizedBox(height: 10),
                    _KeyValueRow(
                      label: 'Autentikasi',
                      value: 'Publik (tanpa API key)',
                    ),
                    SizedBox(height: 10),
                    _KeyValueRow(
                      label: 'Sumber Foto',
                      value: 'Wikimedia Commons & Wikipedia (aset lokal)',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              const Text(
                'Tim Pengembang',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppColors.navy,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Proyek Kelompok Pemrograman Aplikasi Bergerak',
                style: TextStyle(fontSize: 13, color: AppColors.mutedText),
              ),
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: AppColors.lightGray,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    for (int i = 0; i < _teamMembers.length; i++) ...[
                      _TeamMemberRow(
                        index: i + 1,
                        member: _teamMembers[i],
                      ),
                      if (i != _teamMembers.length - 1)
                        const Divider(height: 1, color: Color(0xFFE2E8F0)),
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

  Widget _buildAppHeaderCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.navy,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: AppColors.softBlue,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.airplanemode_active_rounded,
              size: 32,
              color: AppColors.navy,
            ),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Daftar Bandara Indonesia',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.white,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Versi 1.0.0 · Flutter & Dart',
                  style: TextStyle(
                    fontSize: 12,
                    color: Color(0xFFD6E2F0),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _KeyValueRow extends StatelessWidget {
  const _KeyValueRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: AppColors.mutedText),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.navy,
          ),
        ),
      ],
    );
  }
}

class _TeamMemberRow extends StatelessWidget {
  const _TeamMemberRow({required this.index, required this.member});

  final int index;
  final _TeamMember member;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.softBlue,
              borderRadius: BorderRadius.circular(10),
            ),
            alignment: Alignment.center,
            child: Text(
              '$index',
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColors.navy,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  member.name,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.navy,
                  ),
                ),
                Text(
                  '${member.nim} · ${member.role}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.mutedText,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
