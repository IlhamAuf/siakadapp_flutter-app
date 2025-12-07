import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../data/models/absensi_model.dart';
import '../../domain/entities/absensi.dart';
import '../../domain/repositories/absensi_repository.dart';
import '../../domain/entities/next_meeting.dart';

part 'absensi_event.dart';
part 'absensi_state.dart';

@injectable
class AbsensiBloc extends Bloc<AbsensiEvent, AbsensiState> {
  final AbsensiRepository repository;

  AbsensiBloc(this.repository) : super(AbsensiInitial()) {
    on<LoadAbsensiByKrs>(_onLoadAbsensiByKrs);
    on<LoadAbsensiStats>(_onLoadAbsensiStats);
    on<CreateAbsensi>(_onCreateAbsensi);
    on<CheckNextMeeting>(_onCheckNextMeeting);
  }

  Future<void> _onLoadAbsensiByKrs(
    LoadAbsensiByKrs event,
    Emitter<AbsensiState> emit,
  ) async {
    emit(AbsensiLoading());
    
    // Fetch History
    final historyResult = await repository.getAbsensiByKrs(event.krsId);
    
    // Fetch Next Meeting (independently)
    NextMeeting? nextMeeting;
    final nextMeetingResult = await repository.getNextMeeting(event.krsId);
    nextMeetingResult.fold(
      (failure) => null, // Ignore failure for next meeting, just show null
      (data) => nextMeeting = data,
    );

    historyResult.fold(
      (failure) => emit(AbsensiFailure(failure.message)),
      (absensiList) => emit(AbsensiByKrsLoaded(
        absensiList, 
        nextMeeting: nextMeeting
      )),
    );
  }

  Future<void> _onLoadAbsensiStats(
    LoadAbsensiStats event,
    Emitter<AbsensiState> emit,
  ) async {
    emit(AbsensiLoading());
    final result = await repository.getAbsensiStats(tahunAkademikId: event.tahunAkademikId);
    result.fold(
      (failure) => emit(AbsensiFailure(failure.message)),
      (stats) => emit(AbsensiStatsLoaded(stats)),
    );
  }

  Future<void> _onCreateAbsensi(
    CreateAbsensi event,
    Emitter<AbsensiState> emit,
  ) async {
    emit(AbsensiLoading());
    final result = await repository.absenMasuk(event.absensi);
    result.fold(
      (failure) => emit(AbsensiFailure(failure.message)),
      (_) => emit(AbsensiCreated()),
    );
  }

  Future<void> _onCheckNextMeeting(
    CheckNextMeeting event,
    Emitter<AbsensiState> emit,
  ) async {
    emit(AbsensiLoading());
    final result = await repository.getNextMeeting(event.krsId);
    result.fold(
      (failure) => emit(AbsensiFailure(failure.message)),
      (nextMeeting) => emit(NextMeetingLoaded(nextMeeting)),
    );
  }
}
