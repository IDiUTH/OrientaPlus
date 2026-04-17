import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../app/theme/app_colors.dart';
import '../../providers/pet_report_form_provider.dart';

class ReportPetScreen extends ConsumerStatefulWidget {
  const ReportPetScreen({super.key});

  @override
  ConsumerState<ReportPetScreen> createState() => _ReportPetScreenState();
}

class _ReportPetScreenState extends ConsumerState<ReportPetScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _locationController = TextEditingController();
  final _contactController = TextEditingController();

  final ImagePicker _imagePicker = ImagePicker();

  bool _isSubmitting = false;

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _locationController.dispose();
    _contactController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    try {
      final file = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 75,
      );

      if (file == null) return;

      ref.read(petReportFormProvider.notifier).setSelectedImage(
            File(file.path),
          );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No se pudo seleccionar la imagen.'),
        ),
      );
    }
  }

  Future<void> _loadCurrentLocation() async {
    await ref.read(petReportFormProvider.notifier).loadCurrentLocation();

    final state = ref.read(petReportFormProvider);

    if (!mounted) return;

    if (state.errorMessage != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(state.errorMessage!),
        ),
      );
    } else if (state.latitude != null && state.longitude != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Ubicación obtenida correctamente.'),
        ),
      );
    }
  }

  Future<void> _submitForm() async {
    final formState = ref.read(petReportFormProvider);

    if (!_formKey.currentState!.validate()) return;

    if (formState.selectedImage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Selecciona una imagen de la mascota.'),
        ),
      );
      return;
    }

    if (formState.latitude == null || formState.longitude == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Debes obtener la ubicación de la mascota.'),
        ),
      );
      return;
    }

    setState(() {
      _isSubmitting = true;
    });

    try {
      await Future.delayed(const Duration(milliseconds: 900));

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Reporte listo para guardar: ${_nameController.text.trim()}',
          ),
        ),
      );

      Navigator.of(context).pop();
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Ocurrió un error al preparar el reporte.'),
        ),
      );
    } finally {
      if (!mounted) return;

      setState(() {
        _isSubmitting = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final formState = ref.watch(petReportFormProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reportar mascota'),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text(
                'Completa la información para ayudar a encontrar la mascota.',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 20),
              Text(
                'Foto de la mascota',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 10),
              InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: _pickImage,
                child: Container(
                  height: 210,
                  decoration: BoxDecoration(
                    color: AppColors.navy.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: AppColors.navy.withOpacity(0.12),
                    ),
                  ),
                  child: formState.selectedImage != null
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Image.file(
                            formState.selectedImage!,
                            fit: BoxFit.cover,
                            width: double.infinity,
                          ),
                        )
                      : Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.add_a_photo_rounded,
                              size: 46,
                              color: AppColors.navy,
                            ),
                            const SizedBox(height: 10),
                            Text(
                              'Toca para seleccionar una imagen',
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                          ],
                        ),
                ),
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Nombre de la mascota',
                  prefixIcon: Icon(Icons.pets_rounded),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Ingresa el nombre de la mascota.';
                  }
                  if (value.trim().length < 2) {
                    return 'Ingresa un nombre válido.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: formState.selectedSpecies,
                decoration: const InputDecoration(
                  labelText: 'Especie',
                  prefixIcon: Icon(Icons.category_rounded),
                ),
                items: const [
                  DropdownMenuItem(
                    value: 'Perro',
                    child: Text('Perro'),
                  ),
                  DropdownMenuItem(
                    value: 'Gato',
                    child: Text('Gato'),
                  ),
                  DropdownMenuItem(
                    value: 'Otro',
                    child: Text('Otro'),
                  ),
                ],
                onChanged: (value) {
                  if (value == null) return;
                  ref.read(petReportFormProvider.notifier).setSpecies(value);
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descriptionController,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: 'Descripción',
                  alignLabelWithHint: true,
                  prefixIcon: Icon(Icons.description_rounded),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Describe la mascota.';
                  }
                  if (value.trim().length < 10) {
                    return 'Agrega una descripción más detallada.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _locationController,
                decoration: const InputDecoration(
                  labelText: 'Lugar donde se perdió o encontró',
                  prefixIcon: Icon(Icons.location_on_rounded),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Ingresa una referencia del lugar.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _contactController,
                decoration: const InputDecoration(
                  labelText: 'Nombre de contacto',
                  prefixIcon: Icon(Icons.person_rounded),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Ingresa un nombre de contacto.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              Text(
                'Ubicación GPS',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 10),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (formState.latitude != null &&
                          formState.longitude != null) ...[
                        Text(
                          'Latitud: ${formState.latitude}',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Longitud: ${formState.longitude}',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 14),
                      ] else ...[
                        Text(
                          'Aún no se ha obtenido la ubicación.',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 14),
                      ],
                      ElevatedButton.icon(
                        onPressed: formState.isLoadingLocation
                            ? null
                            : _loadCurrentLocation,
                        icon: formState.isLoadingLocation
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Icon(Icons.my_location_rounded),
                        label: Text(
                          formState.isLoadingLocation
                              ? 'Obteniendo ubicación...'
                              : 'Usar ubicación actual',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 28),
              ElevatedButton(
                onPressed: _isSubmitting ? null : _submitForm,
                child: _isSubmitting
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Text('Guardar reporte'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}