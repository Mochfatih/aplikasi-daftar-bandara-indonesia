import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/app_theme.dart';

/// Menampilkan foto asli bandara dari aset lokal `assets/images/<IATA>.<ext>`.
/// Jika file foto belum tersedia, menampilkan ilustrasi pesawat sebagai pengganti.
class AirportPhoto extends StatefulWidget {
  const AirportPhoto({
    super.key,
    required this.iataCode,
    required this.width,
    required this.height,
    this.borderRadius = 14,
    this.iconSize = 32,
  });

  final String iataCode;
  final double width;
  final double height;
  final double borderRadius;
  final double iconSize;

  static Map<String, String>? _cachedLookup;
  static Future<Map<String, String>>? _assetLookupFuture;

  /// Memetakan kode IATA (huruf besar) ke path aset lokal yang tersedia di bundle.
  static Future<Map<String, String>> _loadLocalPhotoMap() {
    return _assetLookupFuture ??= _buildLocalPhotoMap();
  }

  static Future<Map<String, String>> _buildLocalPhotoMap() async {
    try {
      final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
      final Map<String, String> lookup = {};
      const allowedExtensions = {'.jpg', '.jpeg', '.png', '.webp'};

      for (final assetPath in manifest.listAssets()) {
        if (!assetPath.startsWith('assets/images/')) continue;
        final fileName = assetPath.substring('assets/images/'.length);
        final dotIndex = fileName.lastIndexOf('.');
        if (dotIndex <= 0) continue;

        final ext = fileName.substring(dotIndex).toLowerCase();
        if (!allowedExtensions.contains(ext)) continue;

        final code = fileName.substring(0, dotIndex).toUpperCase();
        lookup.putIfAbsent(code, () => assetPath);
      }
      _cachedLookup = lookup;
      return lookup;
    } catch (_) {
      _cachedLookup = const {};
      return const {};
    }
  }

  @override
  State<AirportPhoto> createState() => _AirportPhotoState();
}

class _AirportPhotoState extends State<AirportPhoto> {
  String? _assetPath;

  @override
  void initState() {
    super.initState();
    _assetPath = AirportPhoto._cachedLookup?[widget.iataCode.toUpperCase()];
    if (AirportPhoto._cachedLookup == null) {
      _resolveAsset();
    }
  }

  @override
  void didUpdateWidget(covariant AirportPhoto oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.iataCode != widget.iataCode) {
      final cached = AirportPhoto._cachedLookup;
      if (cached != null) {
        _assetPath = cached[widget.iataCode.toUpperCase()];
      } else {
        _resolveAsset();
      }
    }
  }

  Future<void> _resolveAsset() async {
    final lookup = await AirportPhoto._loadLocalPhotoMap();
    final matched = lookup[widget.iataCode.toUpperCase()];
    if (!mounted) return;
    if (matched != _assetPath) {
      setState(() {
        _assetPath = matched;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(widget.borderRadius),
      child: Container(
        width: widget.width,
        height: widget.height,
        color: AppColors.softBlue,
        child: _assetPath != null
            ? Image.asset(
                _assetPath!,
                width: widget.width,
                height: widget.height,
                fit: BoxFit.cover,
                gaplessPlayback: true,
                errorBuilder: (_, _, _) => _buildPlaceholder(),
              )
            : _buildPlaceholder(),
      ),
    );
  }

  Widget _buildPlaceholder() {
    return Center(
      child: Icon(
        Icons.airplanemode_active_rounded,
        size: widget.iconSize,
        color: AppColors.navy,
      ),
    );
  }
}
