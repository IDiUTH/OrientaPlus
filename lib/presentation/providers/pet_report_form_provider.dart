import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';

class PetReportFormState {
  const PetReportFormState({
    this.selectedImage,
    this.selectedSpecies = 'Perro',
    this.latitude,
    this.longitude,
    this.isLoadingLocation = false,
    this.errorMessage,
  });

  final File? selectedImage;
  final String selectedSpecies;
  final double? latitude;
  final double? longitude;
  final bool isLoadingLocation;
  final String? errorMessage;

  PetReportFormState copyWith({
    File? selectedImage,
    bool clearImage = false,
    String? selectedSpecies,
    double? latitude,
    double? longitude,
    bool clearLocation = false,
    bool? isLoadingLocation,
    String? errorMessage,
    bool clearError = false,
  }) {
    return PetReportFormState(
      selectedImage:
          clearImage ? null : (selectedImage ?? this.selectedImage),
      selectedSpecies: selectedSpecies ?? this.selectedSpecies,
      latitude: clearLocation ? null : (latitude ?? this.latitude),
      longitude: clearLocation ? null : (longitude ?? this.longitude),
      isLoadingLocation: isLoadingLocation ?? this.isLoadingLocation,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

class PetReportFormNotifier extends StateNotifier<PetReportFormState> {
  PetReportFormNotifier() : super(const PetReportFormState());

  void setSelectedImage(File file) {
    state = state.copyWith(
      selectedImage: file,
      clearError: true,
    );
  }

  void setSpecies(String species) {
    state = state.copyWith(
      selectedSpecies: species,
      clearError: true,
    );
  }

  Future<void> loadCurrentLocation() async {
    state = state.copyWith(
      isLoadingLocation: true,
      clearError: true,
    );

    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();

      if (!serviceEnabled) {
        state = state.copyWith(
          isLoadingLocation: false,
          errorMessage: 'Los servicios de ubicación están desactivados.',
        );
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied) {
        state = state.copyWith(
          isLoadingLocation: false,
          errorMessage: 'Se denegó el permiso de ubicación.',
        );
        return;
      }

      if (permission == LocationPermission.deniedForever) {
        state = state.copyWith(
          isLoadingLocation: false,
          errorMessage:
              'El permiso de ubicación fue denegado permanentemente.',
        );
        return;
      }

      final position = await Geolocator.getCurrentPosition();

      state = state.copyWith(
        latitude: position.latitude,
        longitude: position.longitude,
        isLoadingLocation: false,
        clearError: true,
      );
    } catch (e) {
      state = state.copyWith(
        isLoadingLocation: false,
        errorMessage: 'No se pudo obtener la ubicación actual.',
      );
    }
  }

  void clearError() {
    state = state.copyWith(clearError: true);
  }
}

final petReportFormProvider =
    StateNotifierProvider<PetReportFormNotifier, PetReportFormState>((ref) {
  return PetReportFormNotifier();
});