import 'dart:io';
import 'package:flutter/foundation.dart'; // For kIsWeb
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
import '../../../absensi/data/models/pertemuan_model.dart';
import '../../../../core/widgets/app_button.dart';

class StudentAbsensiFormPage extends StatefulWidget {
  final PertemuanModel pertemuan;

  const StudentAbsensiFormPage({
    super.key,
    required this.pertemuan,
  });

  @override
  State<StudentAbsensiFormPage> createState() => _StudentAbsensiFormPageState();
}

class _StudentAbsensiFormPageState extends State<StudentAbsensiFormPage> {
  final _formKey = GlobalKey<FormState>();
  final MapController _mapController = MapController();
  final TextEditingController _catatanController = TextEditingController();
  
  // Use XFile to support cross-platform image picking
  XFile? _selectedImage;
  
  Position? _currentPosition;
  bool _isLoadingLocation = false;
  String? _locationError;
  
  String _selectedStatus = 'Hadir';

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  @override
  void dispose() {
    _mapController.dispose();
    _catatanController.dispose();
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
        _selectedImage = pickedFile;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return BlocProvider(
      create: (context) => GetIt.I<AbsensiBloc>(),
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(
          title: Text(
            'Input Absensi',
            style: TextStyle(
              color: Theme.of(context).textTheme.displayLarge?.color,
              fontWeight: FontWeight.bold,
            ),
          ),
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          elevation: 0,
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back_ios_new,
              color: Theme.of(context).textTheme.displayLarge?.color,
            ),
            onPressed: () => context.pop(),
          ),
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
                    // Course Info Card
                    Container(
                      padding: EdgeInsets.all(16.w),
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0xFF2B2A2A) : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isDark ? Colors.white.withOpacity(0.1) : const Color(0xFFE5E7EB),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.pertemuan.mataKuliah,
                            style: TextStyle(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.bold,
                              color: isDark ? Colors.white : Colors.black,
                            ),
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            '${widget.pertemuan.kodeMk} • ${widget.pertemuan.namaKelas}',
                            style: TextStyle(
                              fontSize: 13.sp,
                              color: isDark ? const Color(0xFFCBD5E1) : const Color(0xFF6B7280),
                            ),
                          ),
                          SizedBox(height: 12.h),
                          Divider(color: isDark ? Colors.white.withOpacity(0.1) : Colors.grey.shade300),
                          SizedBox(height: 12.h),
                          Row(
                            children: [
                              Icon(Icons.event, size: 16.sp, color: isDark ? const Color(0xFFCBD5E1) : const Color(0xFF6B7280)),
                              SizedBox(width: 6.w),
                              Text(
                                'Pertemuan ke-${widget.pertemuan.pertemuanKe}',
                                style: TextStyle(
                                  fontSize: 13.sp,
                                  color: isDark ? const Color(0xFFCBD5E1) : const Color(0xFF374151),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 24.h),

                    // Status Kehadiran
                    Text(
                      'Status Kehadiran',
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.black,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Container(
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0xFF2B2A2A) : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isDark ? Colors.white.withOpacity(0.1) : Colors.grey.shade300,
                        ),
                      ),
                      child: Column(
                        children: [
                          RadioListTile<String>(
                            title: Text('Hadir', style: TextStyle(fontSize: 14.sp)),
                            value: 'Hadir',
                            groupValue: _selectedStatus,
                            onChanged: (value) => setState(() => _selectedStatus = value!),
                          ),
                          RadioListTile<String>(
                            title: Text('Izin', style: TextStyle(fontSize: 14.sp)),
                            value: 'Izin',
                            groupValue: _selectedStatus,
                            onChanged: (value) => setState(() => _selectedStatus = value!),
                          ),
                          RadioListTile<String>(
                            title: Text('Sakit', style: TextStyle(fontSize: 14.sp)),
                            value: 'Sakit',
                            groupValue: _selectedStatus,
                            onChanged: (value) => setState(() => _selectedStatus = value!),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 24.h),

                    // Foto Section
                    Text(
                      'Foto Bukti Kehadiran',
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.black,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    GestureDetector(
                      onTap: isLoading ? null : _pickImage,
                      child: Container(
                        height: 200.h,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: isDark ? const Color(0xFF2B2A2A) : Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isDark ? Colors.white.withOpacity(0.1) : Colors.grey.shade300,
                          ),
                        ),
                        child: _selectedImage != null
                            ? ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                // Safe image rendering for Web/Mobile
                                child: kIsWeb
                                    ? Image.network(
                                        _selectedImage!.path,
                                        fit: BoxFit.cover,
                                      )
                                    : Image.file(
                                        File(_selectedImage!.path),
                                        fit: BoxFit.cover,
                                      ),
                              )
                            : Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.camera_alt,
                                    size: 48.sp,
                                    color: isDark ? Colors.grey.shade600 : Colors.grey,
                                  ),
                                  SizedBox(height: 8.h),
                                  Text(
                                    'Ambil Foto',
                                    style: TextStyle(
                                      color: isDark ? const Color(0xFFCBD5E1) : Colors.grey.shade600,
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
                             color: isDark ? Colors.red.shade300 : Colors.red.shade700,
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
                        color: isDark ? Colors.white : Colors.black,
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
                          border: Border.all(
                            color: isDark ? Colors.white.withOpacity(0.1) : Colors.grey.shade300,
                          ),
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
                                tileBuilder: isDark ? (context, tileWidget, tile) {
                                  return ColorFiltered(
                                    colorFilter: const ColorFilter.matrix([
                                      -1, 0, 0, 0, 255,
                                      0, -1, 0, 0, 255,
                                      0, 0, -1, 0, 255,
                                      0, 0, 0, 1, 0,
                                    ]),
                                    child: tileWidget,
                                  );
                                } : null,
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
                        color: isDark ? const Color(0xFF2B2A2A) : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isDark ? Colors.white.withOpacity(0.1) : Colors.grey.shade300,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.location_on,
                            color: isDark ? Colors.blue.shade300 : Colors.blue,
                            size: 32.sp,
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (_isLoadingLocation)
                                  Text(
                                    'Mengambil lokasi...',
                                    style: TextStyle(color: isDark ? Colors.white : Colors.black),
                                  )
                                else if (_locationError != null)
                                  Text(
                                    'Gagal: $_locationError',
                                    style: TextStyle(color: isDark ? Colors.red.shade300 : Colors.red),
                                  )
                                else if (_currentPosition != null)
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Lat: ${_currentPosition!.latitude.toStringAsFixed(6)}',
                                        style: TextStyle(
                                          fontSize: 13.sp,
                                          color: isDark ? Colors.white : Colors.black,
                                        ),
                                      ),
                                      Text(
                                        'Long: ${_currentPosition!.longitude.toStringAsFixed(6)}',
                                        style: TextStyle(
                                          fontSize: 13.sp,
                                          color: isDark ? Colors.white : Colors.black,
                                        ),
                                      ),
                                    ],
                                  )
                                else
                                  Text(
                                    'Lokasi belum tersedia',
                                    style: TextStyle(color: isDark ? Colors.white : Colors.black),
                                  ),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: Icon(
                              Icons.refresh,
                              color: isDark ? Colors.blue.shade300 : Colors.blue,
                            ),
                            onPressed: _isLoadingLocation ? null : _getCurrentLocation,
                          ),
                        ],
                      ),
                    ),
                    
                    SizedBox(height: 24.h),

                    // Catatan (optional)
                    Text(
                      'Catatan (Opsional)',
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.black,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    TextFormField(
                      controller: _catatanController,
                      maxLines: 3,
                      style: TextStyle(color: isDark ? Colors.white : Colors.black),
                      decoration: InputDecoration(
                        hintText: 'Contoh: Terlambat 5 menit',
                        hintStyle: TextStyle(color: isDark ? Colors.grey.shade600 : Colors.grey.shade400),
                        filled: true,
                        fillColor: isDark ? const Color(0xFF2B2A2A) : Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: isDark ? Colors.white.withOpacity(0.1) : Colors.grey.shade300,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: isDark ? Colors.white.withOpacity(0.1) : Colors.grey.shade300,
                          ),
                        ),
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
                            pertemuanId: widget.pertemuan.pertemuanId ?? 0,
                            pertemuanKe: widget.pertemuan.pertemuanKe ?? 0,
                            tanggal: DateFormat('yyyy-MM-dd').format(DateTime.now()),
                            statusKehadiran: _selectedStatus,
                            latitude: _currentPosition!.latitude,
                            longitude: _currentPosition!.longitude,
                            akurasiLokasi: _currentPosition!.accuracy,
                            fotoFile: _selectedImage,
                            catatan: _catatanController.text.isEmpty ? null : _catatanController.text,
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
