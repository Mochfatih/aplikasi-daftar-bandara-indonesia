import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/app_theme.dart';

const Color _pageBg = Color(0xFFF1F5FA);
const Color _hairline = Color(0xFFE3E9F1);
const Color _cardBorder = Color(0xFFD5DEE9);
const Color _passMuted = Color(0xFF9FB4CC);
const Color _amber = Color(0xFFF2B84B);
const Color _chipBg = Color(0xFFE1EAF6);

class _TeamMember {
  const _TeamMember({
    required this.name,
    required this.nim,
    required this.role,
    required this.icon,
    required this.tint,
    required this.onTint,
  });

  final String name;
  final String nim;
  final String role;
  final IconData icon;
  final Color tint;
  final Color onTint;
}

class _ApiInfo {
  const _ApiInfo({required this.label, required this.value});

  final String label;
  final String value;
}

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  static const String _apiUrl = 'https://airportmiles.com/api';

  // Sesuaikan nama dan NIM anggota kelompok Anda di sini.
  static const List<_TeamMember> _teamMembers = [
    _TeamMember(
      name: 'Iktiar Ramadani',
      nim: '230441100053',
      role: 'Halaman Depan & Tema UI',
      icon: Icons.home_rounded,
      tint: Color(0xFFDCE8F5),
      onTint: Color(0xFF11304F),
    ),
    _TeamMember(
      name: 'Liya Rafikasari',
      nim: '230441100145',
      role: 'Integrasi AirportMiles API',
      icon: Icons.api_rounded,
      tint: Color(0xFFD5EFE5),
      onTint: Color(0xFF0B5A44),
    ),
    _TeamMember(
      name: 'Mahrus Syafi Riandi',
      nim: '230441100161',
      role: 'Halaman Daftar & Pencarian',
      icon: Icons.search_rounded,
      tint: Color(0xFFFBE3D3),
      onTint: Color(0xFF8A3B16),
    ),
    _TeamMember(
      name: 'Syarif Hidayatulla',
      nim: '230441100155',
      role: 'Halaman Detail Bandara',
      icon: Icons.local_airport_rounded,
      tint: Color(0xFFE6DCF6),
      onTint: Color(0xFF4A2C86),
    ),
    _TeamMember(
      name: 'Mochfatih',
      nim: '240441100152',
      role: 'Pengujian & Dokumentasi',
      icon: Icons.fact_check_rounded,
      tint: Color(0xFFFBEBC3),
      onTint: Color(0xFF6B4A06),
    ),
  ];

  static const List<_ApiInfo> _apiInfos = [
    _ApiInfo(label: 'Nama API', value: 'AirportMiles API'),
    _ApiInfo(
      label: 'Daftar Referensi',
      value: 'public-apis/public-apis (Transportation)',
    ),
    _ApiInfo(label: 'Cakupan Data', value: 'Bandara di Indonesia berkode IATA'),
    _ApiInfo(label: 'Autentikasi', value: 'Publik (tanpa API key)'),
    _ApiInfo(
      label: 'Sumber Foto',
      value: 'Wikimedia Commons & Wikipedia (aset lokal)',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _pageBg,
      appBar: AppBar(
        backgroundColor: _pageBg,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
        elevation: 0,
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
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const _BoardingPass(),
                  const SizedBox(height: 14),
                  const Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      _TechChip(icon: Icons.flutter_dash, label: 'Flutter'),
                      _TechChip(icon: Icons.code_rounded, label: 'Dart'),
                      _TechChip(icon: Icons.cloud_outlined, label: 'REST API'),
                      _TechChip(
                        icon: Icons.lock_open_rounded,
                        label: 'Tanpa API key',
                      ),
                    ],
                  ),
                  const SizedBox(height: 26),
                  const _SectionTitle(title: 'Sumber Data API'),
                  const SizedBox(height: 10),
                  _ApiCard(infos: _apiInfos, url: _apiUrl),
                  const SizedBox(height: 26),
                  const _SectionTitle(
                    title: 'Tim Pengembang',
                    subtitle: 'Proyek Kelompok Pemrograman Aplikasi Bergerak',
                  ),
                  const SizedBox(height: 10),
                  for (final member in _teamMembers) ...[
                    _TeamMemberCard(member: member),
                    const SizedBox(height: 8),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Kartu utama berbentuk tiket pesawat.
class _BoardingPass extends StatelessWidget {
  const _BoardingPass();

  @override
  Widget build(BuildContext context) {
    const double radius = 22;

    return Column(
      children: [
        Container(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 8),
          decoration: const BoxDecoration(
            color: AppColors.navy,
            borderRadius: BorderRadius.vertical(top: Radius.circular(radius)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: _amber,
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: Transform.rotate(
                      angle: 0.785398,
                      child: const Icon(
                        Icons.flight_rounded,
                        size: 22,
                        color: AppColors.navy,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Daftar Bandara Indonesia',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            color: AppColors.white,
                          ),
                        ),
                        SizedBox(height: 1),
                        Text(
                          'Bandara berkode IATA di seluruh Indonesia',
                          style: TextStyle(fontSize: 12, color: _passMuted),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const _RouteArc(),
              const SizedBox(height: 2),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _RouteEnd(
                    code: 'CGK',
                    city: 'Soekarno-Hatta',
                    alignEnd: false,
                  ),
                  _RouteEnd(code: 'DPS', city: 'Ngurah Rai', alignEnd: true),
                ],
              ),
            ],
          ),
        ),
        // Garis sobekan dengan lekukan di kiri dan kanan.
        SizedBox(
          height: 24,
          child: Stack(
            clipBehavior: Clip.none,
            children: const [
              Positioned.fill(child: ColoredBox(color: AppColors.navy)),
              Positioned.fill(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 18),
                  child: Center(child: _DashedLine(color: Color(0xFF2E4A6B))),
                ),
              ),
              Positioned(left: -12, top: 0, child: _Notch()),
              Positioned(right: -12, top: 0, child: _Notch()),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.fromLTRB(18, 6, 18, 16),
          decoration: const BoxDecoration(
            color: AppColors.navy,
            borderRadius: BorderRadius.vertical(
              bottom: Radius.circular(radius),
            ),
          ),
          child: const Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: _PassField(label: 'Versi', value: '1.0.0'),
                  ),
                  Expanded(
                    child: _PassField(label: 'Dibuat dengan', value: 'Flutter'),
                  ),
                  Expanded(
                    child: _PassField(
                      label: 'Sumber data',
                      value: 'AirportMiles',
                    ),
                  ),
                ],
              ),
              SizedBox(height: 14),
              SizedBox(
                height: 26,
                width: double.infinity,
                child: CustomPaint(painter: _BarcodePainter()),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Garis rute melengkung dari bandara asal ke tujuan, dengan pesawat di puncak.
class _RouteArc extends StatelessWidget {
  const _RouteArc();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: 66,
      width: double.infinity,
      child: Stack(
        children: [
          Positioned.fill(child: CustomPaint(painter: _RoutePainter())),
          Positioned(
            top: 9,
            left: 0,
            right: 0,
            child: Center(
              child: RotatedBox(
                quarterTurns: 1,
                child: Icon(Icons.flight_rounded, size: 22, color: _amber),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RoutePainter extends CustomPainter {
  const _RoutePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final Offset start = Offset(22, size.height - 8);
    final Offset end = Offset(size.width - 22, size.height - 8);
    final Offset control = Offset(size.width / 2, -size.height * 0.27);

    final Path path = Path()
      ..moveTo(start.dx, start.dy)
      ..quadraticBezierTo(control.dx, control.dy, end.dx, end.dy);

    final Paint line = Paint()
      ..color = const Color(0xFF5C7A9C)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    for (final metric in path.computeMetrics()) {
      double distance = 0;
      while (distance < metric.length) {
        canvas.drawPath(metric.extractPath(distance, distance + 5), line);
        distance += 10;
      }
    }

    canvas.drawCircle(start, 5, Paint()..color = _amber);
    canvas.drawCircle(
      end,
      4,
      Paint()
        ..color = _amber
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Barcode hiasan di bagian bawah tiket (pasangan posisi x dan lebar batang).
class _BarcodePainter extends CustomPainter {
  const _BarcodePainter();

  static const List<double> _bars = [
    0,
    3,
    6,
    1.5,
    10,
    4,
    17,
    1.5,
    21,
    2.5,
    27,
    5,
    35,
    1.5,
    39,
    3,
    45,
    1.5,
    50,
    4,
    57,
    2,
    62,
    1.5,
    66,
    5,
    74,
    2,
    79,
    3,
    85,
    1.5,
    90,
    4,
    97,
    1.5,
    101,
    2.5,
    107,
    5,
    115,
    1.5,
    119,
    3,
    125,
    2,
    130,
    4,
    137,
    1.5,
    141,
    3,
    147,
    5,
    155,
    1.5,
    159,
    2.5,
    164,
    4,
    171,
    1.5,
    175,
    3,
    181,
    2,
    186,
    5,
    194,
    1.5,
    198,
    4,
    205,
    2,
    210,
    3,
    216,
    1.5,
    220,
    5,
    228,
    2,
    233,
    3,
    239,
    1.5,
    243,
    4,
    250,
    2.5,
    256,
    1.5,
    260,
    5,
    268,
    1.5,
    272,
    3,
    278,
    2,
    283,
    4,
    290,
    1.5,
    294,
    3,
    299,
    1,
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final double scale = size.width / 300;
    final Paint paint = Paint()..color = const Color(0xFFDCE8F5);
    for (int i = 0; i < _bars.length; i += 2) {
      canvas.drawRect(
        Rect.fromLTWH(_bars[i] * scale, 0, _bars[i + 1] * scale, size.height),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _RouteEnd extends StatelessWidget {
  const _RouteEnd({
    required this.code,
    required this.city,
    required this.alignEnd,
  });

  final String code;
  final String city;
  final bool alignEnd;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: alignEnd
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
      children: [
        Text(
          code,
          style: const TextStyle(
            fontSize: 32,
            height: 1.1,
            fontWeight: FontWeight.w800,
            letterSpacing: 1,
            color: AppColors.white,
          ),
        ),
        const SizedBox(height: 2),
        Text(city, style: const TextStyle(fontSize: 12, color: _passMuted)),
      ],
    );
  }
}

class _PassField extends StatelessWidget {
  const _PassField({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 11.5, color: _passMuted)),
        const SizedBox(height: 3),
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: AppColors.white,
          ),
        ),
      ],
    );
  }
}

class _Notch extends StatelessWidget {
  const _Notch();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24,
      height: 24,
      decoration: const BoxDecoration(color: _pageBg, shape: BoxShape.circle),
    );
  }
}

class _DashedLine extends StatelessWidget {
  const _DashedLine({required this.color, this.dashWidth = 6, this.gap = 5});

  final Color color;
  final double dashWidth;
  final double gap;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final int count = (constraints.maxWidth / (dashWidth + gap)).floor();
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(
            count,
            (_) => Container(width: dashWidth, height: 1.5, color: color),
          ),
        );
      },
    );
  }
}

class _TechChip extends StatelessWidget {
  const _TechChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
      decoration: BoxDecoration(
        color: _chipBg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: AppColors.navy),
          const SizedBox(width: 5),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w500,
              color: AppColors.navy,
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title, this.subtitle});

  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w700,
            color: AppColors.navy,
          ),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 2),
          Text(
            subtitle!,
            style: const TextStyle(fontSize: 13, color: AppColors.mutedText),
          ),
        ],
      ],
    );
  }
}

class _ApiCard extends StatelessWidget {
  const _ApiCard({required this.infos, required this.url});

  final List<_ApiInfo> infos;
  final String url;

  Future<void> _copyUrl(BuildContext context) async {
    await Clipboard.setData(ClipboardData(text: url));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text('URL disalin'),
          behavior: SnackBarBehavior.floating,
          duration: Duration(seconds: 2),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> rows = [
      _InfoRow(label: infos[0].label, value: infos[0].value),
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'URL Sumber',
              style: TextStyle(fontSize: 12, color: AppColors.mutedText),
            ),
            const SizedBox(height: 6),
            Material(
              color: _pageBg,
              borderRadius: BorderRadius.circular(10),
              child: InkWell(
                borderRadius: BorderRadius.circular(10),
                onTap: () => _copyUrl(context),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 9,
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.link_rounded,
                        size: 16,
                        color: AppColors.mutedText,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          url,
                          style: const TextStyle(
                            fontFamily: 'monospace',
                            fontSize: 12.5,
                            color: AppColors.navy,
                          ),
                        ),
                      ),
                      const Icon(
                        Icons.copy_rounded,
                        size: 17,
                        color: AppColors.mutedText,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      for (int i = 1; i < infos.length; i++)
        _InfoRow(label: infos[i].label, value: infos[i].value),
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _cardBorder),
      ),
      child: Column(
        children: [
          for (int i = 0; i < rows.length; i++) ...[
            rows[i],
            if (i != rows.length - 1)
              const Divider(height: 1, thickness: 1, color: _hairline),
          ],
        ],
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
    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Column(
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
        ),
      ),
    );
  }
}

class _TeamMemberCard extends StatelessWidget {
  const _TeamMemberCard({required this.member});

  final _TeamMember member;

  String get _initials {
    final parts = member.name.trim().split(RegExp(r'\s+'));
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return (parts[0].substring(0, 1) + parts[1].substring(0, 1)).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _cardBorder),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: member.tint,
            child: Text(
              _initials,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w800,
                color: member.onTint,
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
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.navy,
                  ),
                ),
                const SizedBox(height: 5),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: member.tint,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(member.icon, size: 13, color: member.onTint),
                      const SizedBox(width: 4),
                      Flexible(
                        child: Text(
                          member.role,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w500,
                            color: member.onTint,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  member.nim.trim(),
                  style: const TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 11.5,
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
