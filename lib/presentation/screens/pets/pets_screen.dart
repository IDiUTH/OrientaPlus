import 'dart:async';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/constants/mock_pet_reports.dart';
import '../../../core/utils/distance_utils.dart';
import '../../../domain/entities/pet_report.dart';
import '../../../routes/route_names.dart';
import '../../widgets/pet_report_card.dart';

class PetsScreen extends StatefulWidget {
  const PetsScreen({super.key});

  @override
  State<PetsScreen> createState() => _PetsScreenState();
}

class _PetsScreenState extends State<PetsScreen> {
  final Completer<GoogleMapController> _mapController = Completer();

  String _selectedSpecies = 'Todos';
  Position? _currentPosition;
  bool _isLoadingLocation = true;

  static const LatLng _defaultCenter = LatLng(14.0723, -87.1921);

  @override
  void initState() {
    super.initState();
    _loadCurrentLocation();
  }

  Future<void> _loadCurrentLocation() async {
    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();

      if (!serviceEnabled) {
        setState(() {
          _isLoadingLocation = false;
        });
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        setState(() {
          _isLoadingLocation = false;
        });
        return;
      }

      final position = await Geolocator.getCurrentPosition();

      if (!mounted) return;

      setState(() {
        _currentPosition = position;
        _isLoadingLocation = false;
      });
    } catch (e) {
      debugPrint('Error al obtener ubicación: $e');

      if (!mounted) return;

      setState(() {
        _isLoadingLocation = false;
      });
    }
  }

  List<PetReport> get _filteredReports {
    if (_selectedSpecies == 'Todos') {
      return mockPetReports;
    }

    return mockPetReports
        .where((report) => report.species == _selectedSpecies)
        .toList();
  }

  Set<Marker> get _markers {
    return _filteredReports.map((report) {
      return Marker(
        markerId: MarkerId(report.id),
        position: LatLng(report.latitude, report.longitude),
        infoWindow: InfoWindow(
          title: report.name,
          snippet: report.locationText,
        ),
      );
    }).toSet();
  }

  String _buildDistanceText(PetReport report) {
    if (_currentPosition == null) {
      return 'Distancia no disponible';
    }

    final km = DistanceUtils.calculateDistanceInKm(
      startLatitude: _currentPosition!.latitude,
      startLongitude: _currentPosition!.longitude,
      endLatitude: report.latitude,
      endLongitude: report.longitude,
    );

    return '${km.toStringAsFixed(1)} km de distancia';
  }

  Future<void> _moveToCurrentLocation() async {
    if (_currentPosition == null) return;

    try {
      final controller = await _mapController.future;

      await controller.animateCamera(
        CameraUpdate.newLatLngZoom(
          LatLng(_currentPosition!.latitude, _currentPosition!.longitude),
          14,
        ),
      );
    } catch (e) {
      debugPrint('Error al mover mapa: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final initialTarget = _currentPosition != null
        ? LatLng(_currentPosition!.latitude, _currentPosition!.longitude)
        : _defaultCenter;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mascotas perdidas'),
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton.small(
            heroTag: 'location_button',
            onPressed: _moveToCurrentLocation,
            child: const Icon(Icons.my_location_rounded),
          ),
          const SizedBox(height: 12),
          FloatingActionButton.extended(
            heroTag: 'report_button',
            onPressed: () {
              context.push(RouteNames.reportPet);
            },
            backgroundColor: AppColors.orange,
            foregroundColor: Colors.white,
            icon: const Icon(Icons.add_rounded),
            label: const Text('Reportar'),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _SpeciesFilterChip(
                    label: 'Todos',
                    isSelected: _selectedSpecies == 'Todos',
                    onTap: () {
                      setState(() {
                        _selectedSpecies = 'Todos';
                      });
                    },
                  ),
                  const SizedBox(width: 8),
                  _SpeciesFilterChip(
                    label: 'Perro',
                    isSelected: _selectedSpecies == 'Perro',
                    onTap: () {
                      setState(() {
                        _selectedSpecies = 'Perro';
                      });
                    },
                  ),
                  const SizedBox(width: 8),
                  _SpeciesFilterChip(
                    label: 'Gato',
                    isSelected: _selectedSpecies == 'Gato',
                    onTap: () {
                      setState(() {
                        _selectedSpecies = 'Gato';
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
          SizedBox(
            height: 280,
            child: Stack(
              children: [
                GoogleMap(
                  initialCameraPosition: CameraPosition(
                    target: initialTarget,
                    zoom: 12.5,
                  ),
                  markers: _markers,
                  myLocationEnabled: _currentPosition != null,
                  myLocationButtonEnabled: false,
                  zoomControlsEnabled: false,
                  onMapCreated: (controller) {
                    if (!_mapController.isCompleted) {
                      _mapController.complete(controller);
                    }
                  },
                ),
                if (_isLoadingLocation)
                  const Center(
                    child: Card(
                      child: Padding(
                        padding: EdgeInsets.all(14),
                        child: CircularProgressIndicator(),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: _filteredReports.isEmpty
                ? const Center(
                    child: Text('No hay reportes para este filtro.'),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: _filteredReports.length,
                    itemBuilder: (context, index) {
                      final report = _filteredReports[index];

                      return PetReportCard(
                        report: report,
                        distanceText: _buildDistanceText(report),
                        onTap: () async {
                          try {
                            final controller = await _mapController.future;

                            await controller.animateCamera(
                              CameraUpdate.newLatLngZoom(
                                LatLng(report.latitude, report.longitude),
                                15,
                              ),
                            );
                          } catch (e) {
                            debugPrint('Error al enfocar marcador: $e');
                          }
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _SpeciesFilterChip extends StatelessWidget {
  const _SpeciesFilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) => onTap(),
    );
  }
}