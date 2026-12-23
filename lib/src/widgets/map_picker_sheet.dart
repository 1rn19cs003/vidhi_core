import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import '../theme/vidhi_theme.dart';
import 'atoms.dart';

class VidhiMapPickerResult {
  final double latitude;
  final double longitude;
  final String addressLine;
  final String? city;
  final String? postalCode;

  const VidhiMapPickerResult({
    required this.latitude,
    required this.longitude,
    required this.addressLine,
    this.city,
    this.postalCode,
  });
}

Future<VidhiMapPickerResult?> showVidhiMapPickerSheet(
  BuildContext context, {
  double? initialLat,
  double? initialLng,
}) {
  return showModalBottomSheet<VidhiMapPickerResult>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    builder: (_) => VidhiMapPickerSheet(
      initialPosition: LatLng(initialLat ?? 12.9716, initialLng ?? 77.5946),
    ),
  );
}

class VidhiMapPickerSheet extends StatefulWidget {
  final LatLng initialPosition;

  const VidhiMapPickerSheet({
    super.key,
    this.initialPosition = const LatLng(12.9716, 77.5946),
  });

  @override
  State<VidhiMapPickerSheet> createState() => _VidhiMapPickerSheetState();
}

class _VidhiMapPickerSheetState extends State<VidhiMapPickerSheet> {
  static const _quickAreas = [
    ('Indiranagar', 12.9784, 77.6408, '560038'),
    ('Koramangala', 12.9352, 77.6245, '560034'),
    ('Jayanagar', 12.9308, 77.5838, '560041'),
    ('Whitefield', 12.9698, 77.7500, '560066'),
    ('Malleshwaram', 13.0031, 77.5643, '560003'),
  ];

  final _mapCtrl = MapController();
  final _searchCtrl = TextEditingController();
  late LatLng _center;
  Timer? _debounce;
  int _geoSeq = 0;
  bool _geocoding = false;
  bool _locating = false;
  bool _searching = false;
  String _addressLine = 'Bengaluru, Karnataka';
  String? _city = 'Bengaluru';
  String? _postalCode = '560001';

  @override
  void initState() {
    super.initState();
    _center = widget.initialPosition;
    _reverseGeocode(_center);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchCtrl.dispose();
    _mapCtrl.dispose();
    super.dispose();
  }

  Future<void> _reverseGeocode(LatLng pos) async {
    final seq = ++_geoSeq;
    if (mounted) setState(() => _geocoding = true);
    try {
      final marks = await placemarkFromCoordinates(pos.latitude, pos.longitude);
      if (seq != _geoSeq || !mounted) return;
      if (marks.isNotEmpty) {
        final p = marks.first;
        final parts = [
          p.name,
          p.subLocality,
          p.locality,
          p.administrativeArea,
        ].where((s) => s != null && s.trim().isNotEmpty).toSet().toList();
        setState(() {
          _addressLine = parts.isNotEmpty
              ? parts.join(', ')
              : '${pos.latitude.toStringAsFixed(5)}, ${pos.longitude.toStringAsFixed(5)}';
          _city = p.locality;
          _postalCode = p.postalCode;
        });
      }
    } catch (_) {
      if (seq == _geoSeq && mounted) {
        setState(() {
          _addressLine =
              'Pin (${pos.latitude.toStringAsFixed(5)}, ${pos.longitude.toStringAsFixed(5)})';
        });
      }
    } finally {
      if (seq == _geoSeq && mounted) setState(() => _geocoding = false);
    }
  }

  void _jumpToQuickArea(String name, double lat, double lng, String pin) {
    final target = LatLng(lat, lng);
    _geoSeq++; // cancel any stale in-flight geocode
    _mapCtrl.move(target, 15.5);
    setState(() {
      _center = target;
      _addressLine = '$name, Bengaluru, Karnataka';
      _city = 'Bengaluru';
      _postalCode = pin;
      _geocoding = false;
    });
  }

  Future<void> _locateMe() async {
    setState(() => _locating = true);
    try {
      final enabled = await Geolocator.isLocationServiceEnabled();
      if (!enabled) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Please turn on Location / GPS on your phone.')),
          );
        }
        return;
      }
      var perm = await Geolocator.checkPermission();
      if (perm == LocationPermission.denied) {
        perm = await Geolocator.requestPermission();
      }
      if (perm == LocationPermission.denied || perm == LocationPermission.deniedForever) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Location permission denied.')),
          );
        }
        return;
      }
      final last = await Geolocator.getLastKnownPosition();
      if (last != null && mounted) {
        final target = LatLng(last.latitude, last.longitude);
        _mapCtrl.move(target, 16);
        setState(() => _center = target);
        unawaited(_reverseGeocode(target));
      }
      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.medium,
          timeLimit: Duration(seconds: 10),
        ),
      );
      if (mounted) {
        final target = LatLng(pos.latitude, pos.longitude);
        _mapCtrl.move(target, 16.5);
        setState(() => _center = target);
        await _reverseGeocode(target);
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not get current location. Try searching or dragging the map.')),
        );
      }
    } finally {
      if (mounted) setState(() => _locating = false);
    }
  }

  Future<void> _searchPlace() async {
    final q = _searchCtrl.text.trim();
    if (q.isEmpty) return;
    setState(() => _searching = true);
    try {
      final locs = await locationFromAddress(q);
      if (locs.isNotEmpty && mounted) {
        final target = LatLng(locs.first.latitude, locs.first.longitude);
        _mapCtrl.move(target, 15.5);
        setState(() => _center = target);
        await _reverseGeocode(target);
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Location not found. Try area or PIN code.')),
        );
      }
    } finally {
      if (mounted) setState(() => _searching = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height * 0.88;
    return Container(
      height: height,
      decoration: const BoxDecoration(
        color: VidhiColors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Column(
              children: [
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: VidhiColors.border,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Select Location',
                        style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
                TextField(
                  controller: _searchCtrl,
                  textInputAction: TextInputAction.search,
                  onSubmitted: (_) => _searchPlace(),
                  decoration: InputDecoration(
                    hintText: 'Search area, landmark, or PIN',
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: _searching
                        ? const Padding(
                            padding: EdgeInsets.all(12),
                            child: SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                          )
                        : IconButton(
                            icon: const Icon(Icons.arrow_forward_rounded, color: VidhiColors.primary),
                            onPressed: _searchPlace,
                          ),
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  height: 34,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: _quickAreas.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 8),
                    itemBuilder: (_, i) {
                      final area = _quickAreas[i];
                      return ActionChip(
                        label: Text(area.$1, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                        onPressed: () => _jumpToQuickArea(area.$1, area.$2, area.$3, area.$4),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Stack(
              alignment: Alignment.center,
              children: [
                FlutterMap(
                  mapController: _mapCtrl,
                  options: MapOptions(
                    initialCenter: _center,
                    initialZoom: 15,
                    onPositionChanged: (pos, hasGesture) {
                      if (hasGesture) {
                        _center = pos.center;
                        _debounce?.cancel();
                        _debounce = Timer(const Duration(milliseconds: 250), () {
                          _reverseGeocode(_center);
                        });
                      }
                    },
                  ),
                  children: [
                    TileLayer(
                      urlTemplate:
                          'https://server.arcgisonline.com/ArcGIS/rest/services/World_Street_Map/MapServer/tile/{z}/{y}/{x}',
                      userAgentPackageName: 'com.vidhi.customer.vidhi_customer',
                      keepBuffer: 2,
                      tileDisplay: const TileDisplay.instantaneous(),
                    ),
                  ],
                ),
                const Padding(
                  padding: EdgeInsets.only(bottom: 36),
                  child: Icon(
                    Icons.location_on_rounded,
                    size: 46,
                    color: VidhiColors.primary,
                  ),
                ),
                Positioned(
                  right: 14,
                  bottom: 14,
                  child: FloatingActionButton.small(
                    tooltip: 'Current Location',
                    backgroundColor: VidhiColors.white,
                    onPressed: _locating ? null : _locateMe,
                    child: _locating
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.my_location_rounded, color: VidhiColors.primary),
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
            decoration: const BoxDecoration(
              color: VidhiColors.white,
              border: Border(top: BorderSide(color: VidhiColors.divider)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    const Icon(Icons.place_outlined, size: 18, color: VidhiColors.primary),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        _geocoding ? 'Updating address...' : _addressLine,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
                if (_postalCode != null && _postalCode!.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    'PIN: $_postalCode',
                    style: const TextStyle(fontSize: 12, color: VidhiColors.textSecondary),
                  ),
                ],
                const SizedBox(height: 12),
                VidhiButton(
                  label: 'Confirm Location',
                  onPressed: () => Navigator.pop(
                    context,
                    VidhiMapPickerResult(
                      latitude: _center.latitude,
                      longitude: _center.longitude,
                      addressLine: _addressLine,
                      city: _city,
                      postalCode: _postalCode,
                    ),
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
