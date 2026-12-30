import 'dart:async';
import 'package:flutter/material.dart';
import '../i18n/vidhi_text.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import '../theme/vidhi_theme.dart';
import 'notice.dart';
import 'atoms.dart';

/// A preset quick-jump area chip displayed in [VidhiMapPickerSheet].
class VidhiQuickArea {
  /// Display label for the chip (e.g. `Indiranagar`).
  final String name;

  /// Latitude of the area center.
  final double latitude;

  /// Longitude of the area center.
  final double longitude;

  /// Optional 6-digit postal/PIN code for the area.
  final String? postalCode;

  /// Creates a [VidhiQuickArea].
  const VidhiQuickArea({
    required this.name,
    required this.latitude,
    required this.longitude,
    this.postalCode,
  });
}

/// Result returned when the user confirms a location in [VidhiMapPickerSheet].
class VidhiMapPickerResult {
  /// Selected latitude.
  final double latitude;

  /// Selected longitude.
  final double longitude;

  /// Reverse-geocoded or selected street/area description; empty when it could not be found.
  final String addressLine;

  /// Locality / city name if available.
  final String? city;

  /// Postal / PIN code if available.
  final String? postalCode;

  /// Creates a [VidhiMapPickerResult].
  const VidhiMapPickerResult({
    required this.latitude,
    required this.longitude,
    required this.addressLine,
    this.city,
    this.postalCode,
  });
}

/// Opens a configurable modal bottom sheet to pick a location on an interactive map.
///
/// Set [enableCurrentLocation], [enableSearch], or pass an empty [quickAreas] list
/// to disable optional controls when your app does not need them.
Future<VidhiMapPickerResult?> showVidhiMapPickerSheet(
  BuildContext context, {
  double? initialLat,
  double? initialLng,
  bool enableCurrentLocation = true,
  bool enableSearch = true,
  List<VidhiQuickArea>? quickAreas,
  String title = 'Select Location',
  String confirmLabel = 'Confirm Location',
}) {
  return showModalBottomSheet<VidhiMapPickerResult>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    builder: (_) => VidhiMapPickerSheet(
      initialPosition: LatLng(initialLat ?? 12.9716, initialLng ?? 77.5946),
      enableCurrentLocation: enableCurrentLocation,
      enableSearch: enableSearch,
      quickAreas: quickAreas,
      title: title,
      confirmLabel: confirmLabel,
    ),
  );
}

/// Interactive OpenStreetMap/Esri map picker widget with reverse geocoding.
class VidhiMapPickerSheet extends StatefulWidget {
  /// Initial map center coordinate.
  final LatLng initialPosition;

  /// Whether to show the floating Current Location button.
  final bool enableCurrentLocation;

  /// Whether to show the top search bar.
  final bool enableSearch;

  /// Optional quick-jump area chips; defaults to Bengaluru hubs when `null`.
  final List<VidhiQuickArea>? quickAreas;

  /// Sheet header title.
  final String title;

  /// Primary confirmation button label.
  final String confirmLabel;

  /// Creates a [VidhiMapPickerSheet].
  const VidhiMapPickerSheet({
    super.key,
    this.initialPosition = const LatLng(12.9716, 77.5946),
    this.enableCurrentLocation = true,
    this.enableSearch = true,
    this.quickAreas,
    this.title = 'Select Location',
    this.confirmLabel = 'Confirm Location',
  });

  @override
  State<VidhiMapPickerSheet> createState() => _VidhiMapPickerSheetState();
}

class _VidhiMapPickerSheetState extends State<VidhiMapPickerSheet> {
  static const _defaultQuickAreas = [
    VidhiQuickArea(
      name: 'Indiranagar',
      latitude: 12.9784,
      longitude: 77.6408,
      postalCode: '560038',
    ),
    VidhiQuickArea(
      name: 'Koramangala',
      latitude: 12.9352,
      longitude: 77.6245,
      postalCode: '560034',
    ),
    VidhiQuickArea(
      name: 'Jayanagar',
      latitude: 12.9308,
      longitude: 77.5838,
      postalCode: '560041',
    ),
    VidhiQuickArea(
      name: 'Whitefield',
      latitude: 12.9698,
      longitude: 77.7500,
      postalCode: '560066',
    ),
    VidhiQuickArea(
      name: 'Malleshwaram',
      latitude: 13.0031,
      longitude: 77.5643,
      postalCode: '560003',
    ),
  ];

  final _mapCtrl = MapController();
  final _searchCtrl = TextEditingController();
  // Created on first use, so a device without address lookup still gets the map
  late final _geocoder = Geocoding();
  late LatLng _center;
  Timer? _debounce;
  int _geoSeq = 0;
  bool _geocoding = false;
  bool _locating = false;
  bool _searching = false;
  // Only ever what was found for this exact place: a guessed PIN would be saved with the address
  String _addressLine = '';
  String? _city;
  String? _postalCode;

  List<VidhiQuickArea> get _areas => widget.quickAreas ?? _defaultQuickAreas;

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

  /// Shown inside the sheet: a message at the bottom of the page would be hidden behind it.
  String? _notice;

  void _say(String text) {
    if (mounted) setState(() => _notice = text);
  }

  Future<void> _reverseGeocode(LatLng pos) async {
    final seq = ++_geoSeq;
    if (mounted) {
      setState(() {
        _geocoding = true;
        _addressLine = '';
        _city = null;
        _postalCode = null;
      });
    }
    try {
      final marks = await _geocoder.placemarkFromCoordinates(
        pos.latitude,
        pos.longitude,
      );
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
          _addressLine = parts.join(', ');
          _city = p.locality;
          _postalCode = p.postalCode;
        });
      }
    } catch (_) {
      // The place on the map is still right; the address is written by hand.
    } finally {
      if (seq == _geoSeq && mounted) setState(() => _geocoding = false);
    }
  }

  void _jumpToQuickArea(VidhiQuickArea area) {
    final target = LatLng(area.latitude, area.longitude);
    _geoSeq++;
    _mapCtrl.move(target, 15.5);
    setState(() {
      _center = target;
      _addressLine = '${area.name}, Bengaluru, Karnataka';
      _city = 'Bengaluru';
      _postalCode = area.postalCode;
      _geocoding = false;
    });
  }

  Future<void> _locateMe() async {
    setState(() {
      _locating = true;
      _notice = null;
    });
    try {
      final enabled = await Geolocator.isLocationServiceEnabled();
      if (!enabled) {
        if (mounted) {
          _say(tr('Please turn on Location / GPS on your phone.'));
        }
        return;
      }
      var perm = await Geolocator.checkPermission();
      if (perm == LocationPermission.denied) {
        perm = await Geolocator.requestPermission();
      }
      if (perm == LocationPermission.denied ||
          perm == LocationPermission.deniedForever) {
        if (mounted) {
          _say(tr('Location permission denied.'));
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
        _say(
          tr(
            'Could not get current location. Try searching or dragging the map.',
          ),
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
      final locs = await _geocoder.locationFromAddress(q);
      if (locs.isNotEmpty && mounted) {
        final target = LatLng(locs.first.latitude, locs.first.longitude);
        _mapCtrl.move(target, 15.5);
        setState(() => _center = target);
        await _reverseGeocode(target);
      }
    } catch (_) {
      if (mounted) {
        _say(tr('Location not found. Try area or PIN code.'));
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
                    Expanded(
                      child: Text(
                        tr(widget.title),
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
                if (_notice != null)
                  VidhiNotice(kind: VidhiNoticeKind.error, text: _notice!),
                if (widget.enableSearch)
                  TextField(
                    controller: _searchCtrl,
                    textInputAction: TextInputAction.search,
                    onSubmitted: (_) => _searchPlace(),
                    decoration: InputDecoration(
                      hintText: tr('Search area, landmark, or PIN'),
                      prefixIcon: const Icon(Icons.search_rounded),
                      suffixIcon: _searching
                          ? const Padding(
                              padding: EdgeInsets.all(12),
                              child: SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              ),
                            )
                          : IconButton(
                              icon: const Icon(
                                Icons.arrow_forward_rounded,
                                color: VidhiColors.primary,
                              ),
                              onPressed: _searchPlace,
                            ),
                    ),
                  ),
                if (_areas.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 34,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: _areas.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 8),
                      itemBuilder: (_, i) {
                        final area = _areas[i];
                        return ActionChip(
                          label: Text(
                            tr(area.name),
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          onPressed: () => _jumpToQuickArea(area),
                        );
                      },
                    ),
                  ),
                ],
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
                        _debounce = Timer(
                          const Duration(milliseconds: 250),
                          () {
                            _reverseGeocode(_center);
                          },
                        );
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
                if (widget.enableCurrentLocation)
                  Positioned(
                    right: 14,
                    bottom: 14,
                    child: FloatingActionButton.small(
                      tooltip: tr('Current Location'),
                      backgroundColor: VidhiColors.white,
                      onPressed: _locating ? null : _locateMe,
                      child: _locating
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(
                              Icons.my_location_rounded,
                              color: VidhiColors.primary,
                            ),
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
                    const Icon(
                      Icons.place_outlined,
                      size: 18,
                      color: VidhiColors.primary,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        _geocoding
                            ? tr('Updating address...')
                            : _addressLine.isNotEmpty
                            ? tr(_addressLine)
                            : tr('Pin ({0}, {1})', [
                                _center.latitude.toStringAsFixed(5),
                                _center.longitude.toStringAsFixed(5),
                              ]),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                if (_postalCode != null && _postalCode!.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    tr('PIN: {0}', [_postalCode]),
                    style: const TextStyle(
                      fontSize: 12,
                      color: VidhiColors.textSecondary,
                    ),
                  ),
                ],
                const SizedBox(height: 12),
                VidhiButton(
                  label: tr(widget.confirmLabel),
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
