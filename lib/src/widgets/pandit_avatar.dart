import 'dart:typed_data';

import 'package:flutter/material.dart';
import '../i18n/vidhi_text.dart';

import '../api/vidhi_api_client.dart';
import '../theme/vidhi_theme.dart';
import 'verified_tick.dart';

/// A Pandit's approved selfie in a circle, with the star rating on its lower edge.
class VidhiPanditAvatar extends StatelessWidget {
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

  /// Shows the green tick: live, with photo, ID and references checked.
  final bool verified;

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
    this.verified = false,
    this.size = 56,
  });

  @override
  Widget build(BuildContext context) {
    final label = ratingCount > 0 ? rating.toStringAsFixed(1) : tr('New');
    return Semantics(
      label: ratingCount > 0
          ? tr('{0}, rated {1} out of 5', [name, label])
          : tr('{0}, no ratings yet', [name]),
      child: SizedBox(
        width: size + 8,
        height: size + 8,
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            VidhiPhotoCircle(
              api: api,
              photoUrl: photoUrl,
              size: size,
              backgroundColor: VidhiColors.warningBg,
              child: Text(
                name.trim().isEmpty ? '?' : name.trim()[0].toUpperCase(),
                style: TextStyle(
                  fontSize: size * 0.4,
                  color: VidhiColors.warningText,
                ),
              ),
            ),
            if (verified)
              Positioned(
                top: 0,
                right: 0,
                child: VidhiVerifiedTick(size: size * 0.32),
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

/// A photo from the server in a circle. [child] stays visible until it has loaded,
/// and when there is none.
class VidhiPhotoCircle extends StatefulWidget {
  /// API client used to fetch the photo.
  final VidhiApiClient? api;

  /// Path returned by the server, or null when there is no photo.
  final String? photoUrl;

  /// Shown instead of the photo, usually the first letter of the name.
  final Widget child;

  /// Diameter of the circle.
  final double size;

  /// Colour behind [child].
  final Color backgroundColor;

  /// Creates the circle.
  const VidhiPhotoCircle({
    super.key,
    required this.child,
    this.api,
    this.photoUrl,
    this.size = 38,
    this.backgroundColor = VidhiColors.primary,
  });

  @override
  State<VidhiPhotoCircle> createState() => _VidhiPhotoCircleState();
}

class _VidhiPhotoCircleState extends State<VidhiPhotoCircle> {
  static final Map<String, Uint8List> _cache = {};
  static final Map<String, Future<Uint8List>> _loading = {};
  Uint8List? _photo;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(VidhiPhotoCircle old) {
    super.didUpdateWidget(old);
    if (old.photoUrl != widget.photoUrl) _load();
  }

  Future<void> _load() async {
    final url = widget.photoUrl;
    final api = widget.api;
    if (api == null || url == null || !url.startsWith('/')) {
      setState(() => _photo = null);
      return;
    }
    var bytes = _cache[url];
    if (bytes == null) {
      try {
        // Several circles with the same photo share one request
        bytes = await (_loading[url] ??= api.getBytes(url).whenComplete(() {
          // Not an arrow: a returned future would wait for itself
          _loading.remove(url);
        }));
        if (_cache.length > 50) _cache.clear();
        _cache[url] = bytes;
      } catch (_) {
        bytes = null; // [child] is shown instead
      }
    }
    if (mounted && widget.photoUrl == url) setState(() => _photo = bytes);
  }

  @override
  Widget build(BuildContext context) => CircleAvatar(
    radius: widget.size / 2,
    backgroundColor: widget.backgroundColor,
    backgroundImage: _photo == null ? null : MemoryImage(_photo!),
    onBackgroundImageError: _photo == null
        ? null
        : (_, _) {
            if (mounted) setState(() => _photo = null);
          },
    child: _photo == null ? widget.child : null,
  );
}
