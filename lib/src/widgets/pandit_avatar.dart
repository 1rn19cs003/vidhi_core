import 'dart:typed_data';

import 'package:flutter/material.dart';
import '../i18n/vidhi_text.dart';

import '../api/vidhi_api_client.dart';
import '../theme/vidhi_theme.dart';

/// A Pandit's approved selfie in a circle, with the star rating on its lower edge.
class VidhiPanditAvatar extends StatefulWidget {
  /// API client used to fetch the photo.
  final VidhiApiClient api;

  /// Path returned by the server, or null when no photo is approved yet.
  final String? photoUrl;

  /// Shown as an initial while there is no photo.
  final String name;

  /// Average rating from approved reviews.
  final double rating;

  /// Number of approved reviews; zero shows "New" instead of a score.
  final int ratingCount;

  /// Diameter of the circle.
  final double size;

  /// Creates the avatar.
  const VidhiPanditAvatar({
    super.key,
    required this.api,
    required this.name,
    this.photoUrl,
    this.rating = 0,
    this.ratingCount = 0,
    this.size = 56,
  });

  @override
  State<VidhiPanditAvatar> createState() => _VidhiPanditAvatarState();
}

class _VidhiPanditAvatarState extends State<VidhiPanditAvatar> {
  static final Map<String, Uint8List> _cache = {};
  Uint8List? _photo;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(VidhiPanditAvatar old) {
    super.didUpdateWidget(old);
    if (old.photoUrl != widget.photoUrl) _load();
  }

  Future<void> _load() async {
    final url = widget.photoUrl;
    if (url == null || !url.startsWith('/')) {
      setState(() => _photo = null);
      return;
    }
    var bytes = _cache[url];
    if (bytes == null) {
      try {
        bytes = await widget.api.getBytes(url);
        if (_cache.length > 50) _cache.clear();
        _cache[url] = bytes;
      } catch (_) {
        return; // the initial stays visible
      }
    }
    if (mounted && widget.photoUrl == url) setState(() => _photo = bytes);
  }

  @override
  Widget build(BuildContext context) {
    final initial = widget.name.trim().isEmpty
        ? '?'
        : widget.name.trim()[0].toUpperCase();
    final label = widget.ratingCount > 0
        ? widget.rating.toStringAsFixed(1)
        : tr('New');
    return Semantics(
      label: widget.ratingCount > 0
          ? tr('{0}, rated {1} out of 5', [widget.name, label])
          : tr('{0}, no ratings yet', [widget.name]),
      child: SizedBox(
        width: widget.size + 8,
        height: widget.size + 8,
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            CircleAvatar(
              radius: widget.size / 2,
              backgroundColor: VidhiColors.warningBg,
              backgroundImage: _photo == null ? null : MemoryImage(_photo!),
              child: _photo == null
                  ? Text(
                      initial,
                      style: TextStyle(
                        fontSize: widget.size * 0.4,
                        color: VidhiColors.warningText,
                      ),
                    )
                  : null,
            ),
            Positioned(
              bottom: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: const Color(0xFFE5E7EB)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.star_rounded,
                      size: 11,
                      color: Color(0xFFF59E0B),
                    ),
                    Text(
                      label,
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF111827),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
