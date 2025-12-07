import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../../../absensi/domain/entities/absensi.dart';
import '../../../absensi/presentation/bloc/absensi_bloc.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../jadwal/data/models/jadwal_model.dart';

class StudentAbsensiFormPage extends StatefulWidget {
  final int krsId;
  final dynamic krs; // Can be used to show course info

  const StudentAbsensiFormPage({
    super.key,
    required this.krsId,
    this.krs,
  });

  @override
  State<StudentAbsensiFormPage> createState() => _StudentAbsensiFormPageState();
}

class _StudentAbsensiFormPageState extends State<StudentAbsensiFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _pertemuanKeController = TextEditingController();
  final MapController _mapController = MapController();
  File? _selectedImage;
  Position? _currentPosition;
  bool _isLoadingLocation = false;
  String? _locationError;

  @override
  void initState() {
    super.initState();
    _pertemuanKeController.text = '1'; // Default value
    _getCurrentLocation();
  }

  @override
  void dispose() {
    _pertemuanKeController.dispose();
    _mapController.dispose();
    super.dispose();
  }

  Future<void> _getCurrentLocation() async {
    setState(() {
      _isLoadingLocation = true;
      _locationError = null;
    });

    try {
      bool serviceEnabled;
      LocationPermission permission;

      // Test if location services are enabled.
      serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        throw Exception('Location services are disabled.');
      }

      permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          throw Exception('Location permissions are denied');
        }
      }

      if (permission == LocationPermission.deniedForever) {
        throw Exception(
            'Location permissions are permanently denied, we cannot request permissions.');
      }

      // When we reach here, permissions are granted and we can
      // continue accessing the position of the device.
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      setState(() {
        _currentPosition = position;
        _isLoadingLocation = false;
      });
      
      // Move map to new location if available
      if (_currentPosition != null) {
          try {
             _mapController.move(LatLng(_currentPosition!.latitude, _currentPosition!.longitude), 16.0);
          } catch(e) {
              // ignore if map not ready
          }
      }

    } catch (e) {
      setState(() {
        _locationError = e.toString();
        _isLoadingLocation = false;
      });
    }
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(
      source: ImageSource.camera,
      maxWidth: 800,
      maxHeight: 800,
      imageQuality: 85,
    );

    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetIt.I<AbsensiBloc>(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Input Absensi'),
        ),
        body: BlocConsumer<AbsensiBloc, AbsensiState>(
          listener: (context, state) {
            if (state is AbsensiCreated) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Absensi berhasil disubmit!'),
                  backgroundColor: Colors.green,
                ),
              );
              context.pop(true); // Return with success
            } else if (state is AbsensiFailure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
          builder: (context, state) {
            final isLoading = state is AbsensiLoading;

            return SingleChildScrollView(
              padding: EdgeInsets.all(16.w),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Course Info
                    if (widget.krs != null) ...[
                      Text(
                        'Mata Kuliah',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: Colors.grey,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Builder(
                        builder: (context) {
                          String mkName = '-';
                          try {
                            if (widget.krs is JadwalModel) {
                                mkName = (widget.krs as JadwalModel).mataKuliah;
                            } else {
                                mkName = widget.krs.kelas?.mataKuliah?.namaMk ?? '-';
                            }
                          } catch (e) {
                            mkName = '-';
                          }
                          
                          return Text(
                            mkName,
                            style: TextStyle(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          );
                        }
                      ),
                      SizedBox(height: 24.h),
                    ],

                    // Input Pertemuan
                    AppTextField(
                      controller: _pertemuanKeController,
                      label: 'Pertemuan Ke',
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Pertemuan ke wajib diisi';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 24.h),

                    // Foto Section
                    Text(
                      'Foto Bukti Kehadiran',
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    GestureDetector(
                      onTap: isLoading ? null : _pickImage,
                      child: Container(
                        height: 200.h,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: _selectedImage != null
                            ? ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.file(
                                  _selectedImage!,
                                  fit: BoxFit.cover,
                                ),
                              )
                            : Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.camera_alt,
                                    size: 48.sp,
                                    color: Colors.grey,
                                  ),
                                  SizedBox(height: 8.h),
                                  Text(
                                    'Ambil Foto',
                                    style: TextStyle(
                                      color: Colors.grey.shade600,
                                    ),
                                  ),
                                ],
                              ),
                      ),
                    ),
                     if (_selectedImage == null)
                       Padding(
                         padding: EdgeInsets.only(top: 8.h),
                         child: Text(
                           '* Foto wajib diisi',
                           style: TextStyle(
                             color: Colors.red.shade700,
                             fontSize: 12.sp,
                           ),
                         ),
                       ),
                    
                    SizedBox(height: 24.h),

                    // Location Section
                    Text(
                      'Lokasi Anda',
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8.h),

                     // MAP WIDGET
                    if (_currentPosition != null)
                      Container(
                        height: 200.h,
                        width: double.infinity,
                        margin: EdgeInsets.only(bottom: 12.h),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: FlutterMap(
                            mapController: _mapController,
                            options: MapOptions(
                              initialCenter: LatLng(
                                _currentPosition!.latitude, 
                                _currentPosition!.longitude
                              ),
                              initialZoom: 16.0,
                            ),
                            children: [
                              TileLayer(
                                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                                userAgentPackageName: 'com.siakad.app',
                              ),
                              MarkerLayer(
                                markers: [
                                  Marker(
                                    point: LatLng(
                                      _currentPosition!.latitude,
                                      _currentPosition!.longitude,
                                    ),
                                    width: 40,
                                    height: 40,
                                    child: const Icon(
                                      Icons.location_on,
                                      color: Colors.red,
                                      size: 40,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),

                    Container(
                      padding: EdgeInsets.all(16.w),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.location_on,
                            color: Colors.blue,
                            size: 32.sp,
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (_isLoadingLocation)
                                  const Text('Mengambil lokasi...')
                                else if (_locationError != null)
                                  Text(
                                    'Gagal: $_locationError',
                                    style: const TextStyle(color: Colors.red),
                                  )
                                else if (_currentPosition != null)
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Lat: ${_currentPosition!.latitude.toStringAsFixed(6)}',
                                        style: TextStyle(fontSize: 13.sp),
                                      ),
                                      Text(
                                        'Long: ${_currentPosition!.longitude.toStringAsFixed(6)}',
                                        style: TextStyle(fontSize: 13.sp),
                                      ),
                                    ],
                                  )
                                else
                                  const Text('Lokasi belum tersedia'),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.refresh),
                            onPressed: _isLoadingLocation ? null : _getCurrentLocation,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 32.h),

                    // Submit Button
                    AppButton(
                      text: 'Kirim Absensi',
                      isLoading: isLoading,
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          if (_selectedImage == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Mohon ambil foto bukti kehadiran'),
                                backgroundColor: Colors.red,
                              ),
                            );
                            return;
                          }

                          if (_currentPosition == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Lokasi belum ditemukan, mohon refresh lokasi'),
                                backgroundColor: Colors.red,
                              ),
                            );
                            return;
                          }

                          final absensi = Absensi(
                            krsId: widget.krsId,
                            pertemuanKe: int.parse(_pertemuanKeController.text),
                            tanggal: DateFormat('yyyy-MM-dd').format(DateTime.now()),
                            statusKehadiran: 'Hadir',
                            latitude: _currentPosition!.latitude,
                            longitude: _currentPosition!.longitude,
                            akurasiLokasi: _currentPosition!.accuracy,
                            fotoFile: _selectedImage,
                          );

                          context.read<AbsensiBloc>().add(CreateAbsensi(absensi));
                        }
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
