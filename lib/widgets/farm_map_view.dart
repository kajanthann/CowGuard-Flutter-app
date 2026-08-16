import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../models/cow.dart';
import '../utils/constants.dart';

enum MapDisplayMode { all, single, alert }

enum MapViewType { bounded, full }

class FarmMapView extends StatefulWidget {
  final MapDisplayMode mode;
  final List<Cow>? cows;
  final Cow? selectedCow;
  final LatLng? alertLocation;
  final String? alertTitle;
  final String? alertMessage;
  final List<LatLng>? boundary;
  final bool showControls;
  final bool interactive;
  final Function(Cow)? onCowTap;

  const FarmMapView({
    super.key,
    this.mode = MapDisplayMode.all,
    this.cows,
    this.selectedCow,
    this.alertLocation,
    this.alertTitle,
    this.alertMessage,
    this.boundary,
    this.showControls = true,
    this.interactive = true,
    this.onCowTap,
  });

  @override
  State<FarmMapView> createState() => _FarmMapViewState();
}

class _FarmMapViewState extends State<FarmMapView> {
  late final MapController _mapController;
  MapViewType _viewType = MapViewType.bounded;
  Cow? _tappedCow;

  List<LatLng> get _effectiveBoundary =>
      widget.boundary ?? AppConstants.initialBoundary;

  @override
  void initState() {
    super.initState();
    _mapController = MapController();
    _tappedCow = widget.selectedCow;
  }

  @override
  void didUpdateWidget(covariant FarmMapView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedCow != oldWidget.selectedCow) {
      _tappedCow = widget.selectedCow;
    }
  }

  LatLngBounds _getBounds() {
    final List<LatLng> points = [..._effectiveBoundary];

    if (widget.mode == MapDisplayMode.all && widget.cows != null) {
      for (final cow in widget.cows!) {
        if (cow.lat != 0 && cow.lng != 0) {
          points.add(cow.coordinates);
        }
      }
    } else if (widget.mode == MapDisplayMode.single && widget.selectedCow != null) {
      points.add(widget.selectedCow!.coordinates);
    } else if (widget.mode == MapDisplayMode.alert && widget.alertLocation != null) {
      points.add(widget.alertLocation!);
    }

    if (points.isEmpty) {
      return LatLngBounds(
        const LatLng(6.8500, 79.9000),
        const LatLng(6.8560, 79.9080),
      );
    }

    return LatLngBounds.fromPoints(points);
  }

  LatLng _getCenter() {
    final bounds = _getBounds();
    return bounds.center;
  }

  void _fitBounds() {
    final bounds = _getBounds();
    _mapController.fitCamera(
      CameraFit.bounds(
        bounds: bounds,
        padding: const EdgeInsets.all(36),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final center = _getCenter();
    final List<Cow> displayCows = widget.mode == MapDisplayMode.single && widget.selectedCow != null
        ? [widget.selectedCow!]
        : (widget.cows ?? []);

    return Stack(
      children: [
        FlutterMap(
          mapController: _mapController,
          options: MapOptions(
            initialCenter: center,
            initialZoom: 16.5,
            interactionOptions: InteractionOptions(
              flags: widget.interactive
                  ? (_viewType == MapViewType.bounded
                      ? InteractiveFlag.drag | InteractiveFlag.pinchZoom | InteractiveFlag.doubleTapZoom
                      : InteractiveFlag.all)
                  : InteractiveFlag.none,
            ),
            onMapReady: () {
              _fitBounds();
            },
          ),
          children: [
            /// OpenStreetMap Tile Layer
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'com.example.cowguard_app',
            ),

            /// Farm Boundary Polygon
            if (_effectiveBoundary.length >= 3)
              PolygonLayer(
                polygons: [
                  Polygon(
                    points: _effectiveBoundary,
                    color: AppColors.primaryLight.withValues(alpha: 0.16),
                    borderColor: AppColors.primary,
                    borderStrokeWidth: 2.5,
                  ),
                ],
              ),

            /// Boundary Corner Markers (when in full view)
            if (_viewType == MapViewType.full && widget.mode == MapDisplayMode.all)
              MarkerLayer(
                markers: List.generate(_effectiveBoundary.length, (i) {
                  final pt = _effectiveBoundary[i];
                  return Marker(
                    point: pt,
                    width: 18,
                    height: 18,
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 1.5),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.3),
                            blurRadius: 3,
                          ),
                        ],
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        '${i + 1}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                }),
              ),

            /// Cow Pins Markers
            if (widget.mode != MapDisplayMode.alert)
              MarkerLayer(
                markers: displayCows.map((cow) {
                  final bool isSelected = _tappedCow?.cowId == cow.cowId;
                  final double pinSize = isSelected ? 34.0 : 28.0;

                  return Marker(
                    point: cow.coordinates,
                    width: pinSize + 12,
                    height: pinSize + 12,
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          _tappedCow = cow;
                        });
                        if (widget.onCowTap != null) {
                          widget.onCowTap!(cow);
                        } else {
                          _showCowDetailBottomSheet(context, cow);
                        }
                      },
                      child: Center(
                        child: Container(
                          width: pinSize,
                          height: pinSize,
                          decoration: BoxDecoration(
                            color: cow.inside ? AppColors.primary : AppColors.danger,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                            boxShadow: [
                              BoxShadow(
                                color: (cow.inside ? AppColors.primary : AppColors.danger)
                                    .withValues(alpha: isSelected ? 0.6 : 0.35),
                                blurRadius: isSelected ? 8 : 4,
                                spreadRadius: isSelected ? 3 : 1,
                              ),
                            ],
                          ),
                          alignment: Alignment.center,
                          child: const Text(
                            '🐄',
                            style: TextStyle(fontSize: 14),
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),

            /// Alert Location Marker
            if (widget.mode == MapDisplayMode.alert && widget.alertLocation != null)
              MarkerLayer(
                markers: [
                  Marker(
                    point: widget.alertLocation!,
                    width: 44,
                    height: 44,
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.danger,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2.5),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.danger.withValues(alpha: 0.5),
                            blurRadius: 8,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      alignment: Alignment.center,
                      child: const Text(
                        '⚠️',
                        style: TextStyle(fontSize: 20),
                      ),
                    ),
                  ),
                ],
              ),
          ],
        ),


        /// Floating Recenter Button
        if (widget.showControls)
          Positioned(
            bottom: 12,
            right: 12,
            child: FloatingActionButton.small(
              heroTag: 'map_recenter_${widget.mode.name}',
              backgroundColor: Colors.white,
              foregroundColor: AppColors.primary,
              elevation: 2,
              onPressed: _fitBounds,
              child: const Icon(Icons.center_focus_strong, size: 20),
            ),
          ),
      ],
    );
  }

  Widget _toggleButton({
    required String title,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.3),
                    blurRadius: 4,
                  ),
                ]
              : null,
        ),
        child: Text(
          title,
          style: TextStyle(
            fontSize: 12,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
            color: selected ? Colors.white : AppColors.textMuted,
          ),
        ),
      ),
    );
  }

  void _showCowDetailBottomSheet(BuildContext context, Cow cow) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        cow.name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark,
                        ),
                      ),
                      Text(
                        cow.cowId,
                        style: const TextStyle(
                          fontSize: 12,
                          fontFamily: 'monospace',
                          color: AppColors.textMuted,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: cow.inside ? AppColors.primaryBg : AppColors.dangerBg,
                      border: Border.all(
                        color: cow.inside ? AppColors.primaryBorder : AppColors.dangerBorder,
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      cow.inside ? 'Inside' : 'Outside',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: cow.inside ? AppColors.primary : AppColors.danger,
                      ),
                    ),
                  ),
                ],
              ),
              const Divider(height: 24, color: AppColors.border),
              _infoRow('Breed', cow.breed),
              _infoRow('Device ID', cow.deviceId),
              _infoRow(
                'Status',
                cow.status,
                valueColor: cow.status == 'Online' ? AppColors.primary : AppColors.danger,
              ),
              _infoRow('Battery', '${cow.battery}%'),
              _infoRow('Coordinates', '${cow.lat.toStringAsFixed(5)}, ${cow.lng.toStringAsFixed(5)}'),
              _infoRow('Last Seen', '${cow.lastSeenDate} ${cow.lastSeenTime} (${cow.lastSeenText})'),
              const SizedBox(height: 8),
            ],
          ),
        );
      },
    );
  }

  Widget _infoRow(String label, String value, {Color? valueColor}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 13, color: AppColors.textMuted),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: valueColor ?? AppColors.textDark,
            ),
          ),
        ],
      ),
    );
  }
}
