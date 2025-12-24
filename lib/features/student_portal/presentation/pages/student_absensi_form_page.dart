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
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../jadwal/data/models/jadwal_model.dart';
// Repositories for KRS Resolution
import '../../../krs/domain/repositories/krs_repository.dart';
import '../../../krs/domain/entities/krs.dart';
import '../../../../features/mahasiswa/domain/repositories/mahasiswa_repository.dart';
import '../../../jadwal/domain/repositories/jadwal_repository.dart';
import '../../../absensi/data/datasources/meeting_service.dart';

class StudentAbsensiFormPage extends StatefulWidget {
  final int krsId; // NOTE: This receives krsId from Detail Page
  final dynamic krs; // Can be used to show course info

  const StudentAbsensiFormPage({
    super.key,
    required this.krsId,
    this.krs,
    this.initialPertemuanKe,
  });

  final int? initialPertemuanKe;

  @override
  State<StudentAbsensiFormPage> createState() => _StudentAbsensiFormPageState();
}

class _StudentAbsensiFormPageState extends State<StudentAbsensiFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _pertemuanKeController = TextEditingController();
  final MapController _mapController = MapController();
  
  // Use XFile to support cross-platform image picking
  XFile? _selectedImage;
  
  Position? _currentPosition;
  bool _isLoadingLocation = false;
  String? _locationError;

  // KRS Resolution State
  bool _isLoadingKrs = true;
  int? _resolvedKrsId; // The real KRS ID to use for submission
  String? _krsError;
  
  // Meeting State
  bool _isMeetingActive = false;
  int? _activePertemuanKe;
  String? _meetingError;

  @override
  void initState() {
    super.initState();
    _pertemuanKeController.text = widget.initialPertemuanKe?.toString() ?? '1';
    _getCurrentLocation();
    _resolveKrsId(); // Resolve the real KRS ID
  }

  @override
  void dispose() {
    _pertemuanKeController.dispose();
    _mapController.dispose();
    super.dispose();
  }

  /// Resolves the actual krsId because we are navigating with kelasId
  Future<void> _resolveKrsId() async {
    try {
      final profileRepo = GetIt.I<MahasiswaRepository>();
      final krsRepo = GetIt.I<KrsRepository>();

      // 1. Get User Profile to find mahasiswaId
      final profileResult = await profileRepo.getProfile();
      profileResult.fold(
        (failure) {
          if (mounted) {
            setState(() {
              _isLoadingKrs = false;
              _krsError = 'Gagal memuat profil: ${failure.message}';
            });
          }
        },
        (profile) async {
          // 2. Get Student's KRS List
          final krsResult = await krsRepo.getStudentKrs(profile.mahasiswaId);
          krsResult.fold(
            (failure) {
              if (mounted) {
                setState(() {
                  _isLoadingKrs = false;
                  _krsError = 'Gagal memuat KRS: ${failure.message}';
                });
              }
            },
            (krsList) {
              // 3. Find KRS matching the KRS ID (widget.krsId passed from Detail Page)
              Krs? foundKrs;
              try {
                foundKrs = krsList.firstWhere(
                  (k) => k.krsId == widget.krsId,
                );
              } catch (e) {
                // Not found
                foundKrs = null;
              }

              if (mounted) {
                setState(() {
                  _isLoadingKrs = false;
                  if (foundKrs != null) {
                    _resolvedKrsId = foundKrs!.krsId;
                    // Check active meeting after resolving KRS
                    _checkActiveMeeting(foundKrs.kelasId);
                  } else {
                    _krsError = 'Anda belum mengambil KRS untuk mata kuliah ini.';
                  }
                });
              }
            },
          );
        },
      );
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoadingKrs = false;
          _krsError = 'Terjadi kesalahan: $e';
        });
      }
    }
  }

  Future<void> _checkActiveMeeting(int kelasId) async {
    try {
      final jadwalRepo = GetIt.I<JadwalRepository>();
      final meetingService = GetIt.I<MeetingService>();

      // 1. Get all student schedules
      final result = await jadwalRepo.getMyJadwal();
      
      result.fold(
        (failure) {
          if (mounted) {
            setState(() {
              _meetingError = 'Gagal memuat jadwal: ${failure.message}';
            });
          }
        },
        (jadwalList) {
          // 2. Filter for this class
          final classSchedules = jadwalList.where((j) => j.kelasId == kelasId).toList();
          
          // 3. Check if any schedule has an active meeting
          int? activePertemuan;
          bool isActive = false;

          for (final jadwal in classSchedules) {
            final pertemuan = meetingService.getActiveMeeting(jadwal.jadwalId);
            if (pertemuan != null) {
              activePertemuan = pertemuan;
              isActive = true;
              break; 
            }
          }

          if (mounted) {
            setState(() {
              _isMeetingActive = isActive;
              _activePertemuanKe = activePertemuan;
              if (isActive && activePertemuan != null) {
                _pertemuanKeController.text = activePertemuan.toString();
              } else {
                _meetingError = 'Tidak ada pertemuan yang sedang berlangsung untuk mata kuliah ini.';
              }
            });
          }
        },
      );
    } catch (e) {
      if (mounted) {
        setState(() {
          _meetingError = 'Terjadi kesalahan saat mengecek pertemuan: $e';
        });
      }
    }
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
        body: _isLoadingKrs 
          ? const Center(child: CircularProgressIndicator())
          : _krsError != null
            ? Center(
                child: Padding(
                  padding: EdgeInsets.all(16.w),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.error_outline, size: 48.sp, color: Colors.orange),
                      SizedBox(height: 16.h),
                      Text(
                        _krsError!,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16.sp, 
                          color: isDark ? const Color(0xFFCBD5E1) : Colors.grey[700],
                        ),
                      ),
                      SizedBox(height: 16.h),
                      ElevatedButton(
                        onPressed: () {
                           setState(() => _isLoadingKrs = true);
                           _resolveKrsId();
                        }, 
                        child: const Text("Coba Lagi"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isDark ? const Color(0xFF1E40AF) : null,
                          foregroundColor: isDark ? Colors.white : null,
                        ),
                      )
                    ],
                  ),
                ),
              )
            : _meetingError != null && !_isMeetingActive
              ? Center(
                  child: Padding(
                    padding: EdgeInsets.all(16.w),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.event_busy, size: 48.sp, color: Colors.orange),
                        SizedBox(height: 16.h),
                        Text(
                          _meetingError!,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16.sp, 
                            color: isDark ? const Color(0xFFCBD5E1) : Colors.grey[700],
                          ),
                        ),
                        SizedBox(height: 16.h),
                        ElevatedButton(
                          onPressed: () {
                             setState(() {
                               _isLoadingKrs = true;
                               _meetingError = null;
                             });
                             _resolveKrsId();
                          }, 
                          child: const Text("Refresh"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isDark ? const Color(0xFF1E40AF) : null,
                            foregroundColor: isDark ? Colors.white : null,
                          ),
                        )
                      ],
                    ),
                  ),
                )
            : BlocConsumer<AbsensiBloc, AbsensiState>(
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
                          color: isDark ? const Color(0xFFCBD5E1) : Colors.grey,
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
                              color: isDark ? Colors.white : Colors.black,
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
                    if (_isMeetingActive)
                      Padding(
                        padding: EdgeInsets.only(top: 8.h),
                        child: Text(
                          'Pertemuan otomatis terisi dari sesi dosen',
                          style: TextStyle(color: Colors.green, fontSize: 12.sp),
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
                          
                          if (_resolvedKrsId == null) {
                             ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Data KRS belum valid, tidak bisa submit'),
                                backgroundColor: Colors.red,
                              ),
                            );
                            return;
                          }

                          final absensi = Absensi(
                            krsId: _resolvedKrsId!, // Use resolved ID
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
