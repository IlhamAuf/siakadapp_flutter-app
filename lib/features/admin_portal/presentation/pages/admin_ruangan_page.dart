import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/di/injection.dart';
import '../../data/models/ruangan_detail_model.dart';
import '../bloc/admin_bloc.dart';
import '../bloc/admin_event.dart';
import '../bloc/admin_state.dart';

class AdminRuanganPage extends StatefulWidget {
  const AdminRuanganPage({super.key});

  @override
  State<AdminRuanganPage> createState() => _AdminRuanganPageState();
}

class _AdminRuanganPageState extends State<AdminRuanganPage> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<AdminPortalBloc>()..add(const LoadAllRuangan()),
      child: Builder(
        builder: (context) {
          final isDarkMode = Theme.of(context).brightness == Brightness.dark;
          
          return Scaffold(
            backgroundColor: isDarkMode ? const Color(0xFF121212) : const Color(0xFFF5F5F5),
            appBar: AppBar(
              title: Text(
                'Kelola Ruangan',
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              backgroundColor: isDarkMode ? const Color(0xFF1E1E1E) : Colors.white,
              elevation: 0,
            ),
            body: BlocConsumer<AdminPortalBloc, AdminState>(
              listener: (context, state) {
                if (state.status == AdminStatus.failure && state.message != null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(state.message!),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
                if (state.status == AdminStatus.success && state.message != null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(state.message!),
                      backgroundColor: Colors.green,
                    ),
                  );
                }
              },
              builder: (context, state) {
                if (state.status == AdminStatus.loading && state.allRuanganList.isEmpty) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state.allRuanganList.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.meeting_room_outlined,
                          size: 80.sp,
                          color: Colors.grey,
                        ),
                        SizedBox(height: 16.h),
                        Text(
                          'Belum ada ruangan',
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: Colors.grey,
                          ),
                        ),
                        SizedBox(height: 24.h),
                        ElevatedButton.icon(
                          onPressed: () => _showRuanganDialog(context),
                          icon: const Icon(Icons.add),
                          label: const Text('Tambah Ruangan'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF6366F1),
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return RefreshIndicator(
                  onRefresh: () async {
                    context.read<AdminPortalBloc>().add(const LoadAllRuangan());
                  },
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: EdgeInsets.all(16.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildHeader(context, state),
                        SizedBox(height: 16.h),
                        _buildRuanganTable(context, state, isDarkMode),
                      ],
                    ),
                  ),
                );
              },
            ),
            floatingActionButton: FloatingActionButton.extended(
              onPressed: () => _showRuanganDialog(context),
              backgroundColor: const Color(0xFF6366F1),
              icon: const Icon(Icons.add, color: Colors.white),
              label: const Text('Tambah Ruangan', style: TextStyle(color: Colors.white)),
            ),
          );
        }
      ),
    );
  }

  Widget _buildHeader(BuildContext context, AdminState state) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Total: ${state.allRuanganList.length} ruangan',
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
            color: Colors.grey[600],
          ),
        ),
        IconButton(
          onPressed: () {
            context.read<AdminPortalBloc>().add(const LoadAllRuangan());
          },
          icon: Icon(Icons.refresh, size: 24.sp),
          tooltip: 'Refresh',
        ),
      ],
    );
  }

  Widget _buildRuanganTable(BuildContext context, AdminState state, bool isDarkMode) {
    return Container(
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF1E1E1E) : Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12.r),
        child: Scrollbar(
          thumbVisibility: true,
          trackVisibility: true,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.only(bottom: 16.h),
            child: DataTable(
              headingRowColor: WidgetStateProperty.all(
                isDarkMode ? const Color(0xFF2D2D2D) : const Color(0xFFF5F5F5),
              ),
              showCheckboxColumn: false,
              columns: [
                DataColumn(
                  label: Text(
                    'Kode',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp),
                  ),
                ),
                DataColumn(
                  label: Text(
                    'Nama Ruangan',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp),
                  ),
                ),
                DataColumn(
                  label: Text(
                    'Kapasitas',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp),
                  ),
                ),
                DataColumn(
                  label: Text(
                    'Lokasi',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp),
                  ),
                ),
                DataColumn(
                  label: Text(
                    'Fasilitas',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp),
                  ),
                ),
                DataColumn(
                  label: Text(
                    'Status',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp),
                  ),
                ),
                DataColumn(
                  label: Text(
                    'Aksi',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp),
                  ),
                ),
              ],
              rows: state.allRuanganList.map((ruangan) {
                return DataRow(
                  onSelectChanged: (_) => _showRuanganDialog(context, ruangan: ruangan),
                  cells: [
                    DataCell(Text(ruangan.kodeRuangan, style: TextStyle(fontSize: 14.sp))),
                    DataCell(Text(ruangan.namaRuangan, style: TextStyle(fontSize: 14.sp))),
                    DataCell(Text('${ruangan.kapasitas ?? '-'}', style: TextStyle(fontSize: 14.sp))),
                    DataCell(Text(ruangan.lokasi, style: TextStyle(fontSize: 14.sp))),
                    DataCell(
                      SizedBox(
                        width: 150.w,
                        child: Text(
                          ruangan.fasilitas ?? '-',
                          style: TextStyle(fontSize: 14.sp),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                    DataCell(_buildStatusChip(ruangan.isActive)),
                    DataCell(
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: Icon(Icons.edit, size: 20.sp, color: Colors.blue),
                            onPressed: () => _showRuanganDialog(context, ruangan: ruangan),
                            tooltip: 'Edit',
                          ),
                          IconButton(
                            icon: Icon(Icons.delete, size: 20.sp, color: Colors.red),
                            onPressed: () => _showDeleteConfirmation(context, ruangan),
                            tooltip: 'Hapus',
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              }).toList(),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatusChip(bool isActive) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: isActive ? Colors.green.withOpacity(0.1) : Colors.red.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Text(
        isActive ? 'Aktif' : 'Nonaktif',
        style: TextStyle(
          color: isActive ? Colors.green : Colors.red,
          fontSize: 12.sp,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  void _showRuanganDialog(BuildContext context, {RuanganDetailModel? ruangan}) {
    final isEdit = ruangan != null;
    final formKey = GlobalKey<FormState>();
    
    // Capture bloc from context (must be passed from the builder usage of context)
    final bloc = context.read<AdminPortalBloc>();

    final kodeController = TextEditingController(text: ruangan?.kodeRuangan ?? '');
    final namaController = TextEditingController(text: ruangan?.namaRuangan ?? '');
    final kapasitasController = TextEditingController(text: ruangan?.kapasitas?.toString() ?? '');
    final gedungController = TextEditingController(text: ruangan?.gedung ?? '');
    final lantaiController = TextEditingController(text: ruangan?.lantai?.toString() ?? '');
    final fasilitasController = TextEditingController(text: ruangan?.fasilitas ?? '');
    bool isActive = ruangan?.isActive ?? true;

    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(
            isEdit ? 'Edit Ruangan' : 'Tambah Ruangan',
            style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
          ),
          content: SizedBox(
            width: 400.w,
            child: Form(
              key: formKey,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextFormField(
                      controller: kodeController,
                      decoration: InputDecoration(
                        labelText: 'Kode Ruangan *',
                        hintText: 'Contoh: R101, LAB-1',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.r)),
                      ),
                      enabled: !isEdit,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Kode ruangan wajib diisi';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 12.h),
                    TextFormField(
                      controller: namaController,
                      decoration: InputDecoration(
                        labelText: 'Nama Ruangan *',
                        hintText: 'Contoh: Ruangan 101',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.r)),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Nama ruangan wajib diisi';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 12.h),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: kapasitasController,
                            decoration: InputDecoration(
                              labelText: 'Kapasitas',
                              hintText: '40',
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.r)),
                            ),
                            keyboardType: TextInputType.number,
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: TextFormField(
                            controller: lantaiController,
                            decoration: InputDecoration(
                              labelText: 'Lantai',
                              hintText: '1',
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.r)),
                            ),
                            keyboardType: TextInputType.number,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12.h),
                    TextFormField(
                      controller: gedungController,
                      decoration: InputDecoration(
                        labelText: 'Gedung',
                        hintText: 'Contoh: Gedung A',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.r)),
                      ),
                    ),
                    SizedBox(height: 12.h),
                    TextFormField(
                      controller: fasilitasController,
                      decoration: InputDecoration(
                        labelText: 'Fasilitas',
                        hintText: 'Contoh: AC, Projector, Whiteboard',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.r)),
                      ),
                      maxLines: 2,
                    ),
                    if (isEdit) ...[
                      SizedBox(height: 12.h),
                      SwitchListTile(
                        title: Text('Status Aktif', style: TextStyle(fontSize: 14.sp)),
                        value: isActive,
                        onChanged: (value) {
                          setDialogState(() {
                            isActive = value;
                          });
                        },
                        contentPadding: EdgeInsets.zero,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  if (isEdit) {
                    bloc.add(UpdateRuangan(
                      ruanganId: ruangan!.ruanganId,
                      namaRuangan: namaController.text,
                      kapasitas: int.tryParse(kapasitasController.text),
                      gedung: gedungController.text.isEmpty ? null : gedungController.text,
                      lantai: int.tryParse(lantaiController.text),
                      fasilitas: fasilitasController.text.isEmpty ? null : fasilitasController.text,
                      isActive: isActive,
                    ));
                  } else {
                    bloc.add(CreateRuangan(
                      kodeRuangan: kodeController.text,
                      namaRuangan: namaController.text,
                      kapasitas: int.tryParse(kapasitasController.text),
                      gedung: gedungController.text.isEmpty ? null : gedungController.text,
                      lantai: int.tryParse(lantaiController.text),
                      fasilitas: fasilitasController.text.isEmpty ? null : fasilitasController.text,
                    ));
                  }
                  
                  Navigator.pop(dialogContext);
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6366F1),
                foregroundColor: Colors.white,
              ),
              child: Text(isEdit ? 'Simpan' : 'Tambah'),
            ),
          ],
        ),
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context, RuanganDetailModel ruangan) {
    // Capture bloc
    final bloc = context.read<AdminPortalBloc>();
    
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('Hapus Ruangan', style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold)),
        content: Text(
          'Apakah Anda yakin ingin menghapus ruangan "${ruangan.displayName}"?',
          style: TextStyle(fontSize: 14.sp),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              bloc.add(DeleteRuangan(ruangan.ruanganId));
              Navigator.pop(dialogContext);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }
}

