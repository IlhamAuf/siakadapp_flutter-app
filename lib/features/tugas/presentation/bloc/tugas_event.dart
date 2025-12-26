part of 'tugas_bloc.dart';

abstract class TugasEvent extends Equatable {
  const TugasEvent();

  @override
  List<Object?> get props => [];
}

class LoadStudentTugas extends TugasEvent {
  const LoadStudentTugas();
}

class LoadStudentClasses extends TugasEvent {
  const LoadStudentClasses();
}

class LoadTugasForClass extends TugasEvent {
  final int kelasId;
  const LoadTugasForClass(this.kelasId);

  @override
  List<Object?> get props => [kelasId];
}

class RefreshTugas extends TugasEvent {
  const RefreshTugas();
}

class SubmitTugas extends TugasEvent {
  final int tugasId;
  final String fileTugas;
  final String catatan;

  const SubmitTugas({
    required this.tugasId,
    required this.fileTugas,
    required this.catatan,
  });

  @override
  List<Object?> get props => [tugasId, fileTugas, catatan];
}
