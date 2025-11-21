import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/approve_krs.dart';
import '../../domain/usecases/create_krs.dart';
import '../../domain/usecases/delete_krs.dart';
import '../../domain/usecases/get_all_krs.dart';
import 'krs_event.dart';
import 'krs_state.dart';

@injectable
class KrsBloc extends Bloc<KrsEvent, KrsState> {
  final GetAllKrs getAllKrs;
  final CreateKrs createKrs;
  final ApproveKrs approveKrs;
  final DeleteKrs deleteKrs;

  KrsBloc({
    required this.getAllKrs,
    required this.createKrs,
    required this.approveKrs,
    required this.deleteKrs,
  }) : super(KrsInitial()) {
    on<GetKrsList>(_onGetKrsList);
    on<CreateKrsEvent>(_onCreateKrs);
    on<ApproveKrsEvent>(_onApproveKrs);
    on<DeleteKrsEvent>(_onDeleteKrs);
  }

  Future<void> _onGetKrsList(GetKrsList event, Emitter<KrsState> emit) async {
    emit(KrsLoading());
    final result = await getAllKrs(NoParams());
    result.fold(
      (failure) => emit(KrsError(failure.message)),
      (krsList) => emit(KrsLoaded(krsList)),
    );
  }

  Future<void> _onCreateKrs(CreateKrsEvent event, Emitter<KrsState> emit) async {
    emit(KrsLoading());
    final result = await createKrs(CreateKrsParams(krs: event.krs));
    result.fold(
      (failure) => emit(KrsError(failure.message)),
      (_) {
        emit(const KrsSuccess('KRS berhasil dibuat'));
        add(GetKrsList());
      },
    );
  }

  Future<void> _onApproveKrs(ApproveKrsEvent event, Emitter<KrsState> emit) async {
    emit(KrsLoading());
    final result = await approveKrs(ApproveKrsParams(
      id: event.id,
      statusPersetujuan: event.statusPersetujuan,
      disetujuiOlehDosenPa: event.disetujuiOlehDosenPa,
    ));
    result.fold(
      (failure) => emit(KrsError(failure.message)),
      (_) {
        emit(const KrsSuccess('KRS berhasil disetujui'));
        add(GetKrsList());
      },
    );
  }

  Future<void> _onDeleteKrs(DeleteKrsEvent event, Emitter<KrsState> emit) async {
    emit(KrsLoading());
    final result = await deleteKrs(DeleteKrsParams(id: event.id));
    result.fold(
      (failure) => emit(KrsError(failure.message)),
      (_) {
        emit(const KrsSuccess('KRS berhasil dihapus'));
        add(GetKrsList());
      },
    );
  }
}
