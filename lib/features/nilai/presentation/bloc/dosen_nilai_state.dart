part of 'dosen_nilai_bloc.dart';

abstract class DosenNilaiState extends Equatable {
  const DosenNilaiState();
  
  @override
  List<Object?> get props => [];
}

class DosenNilaiInitial extends DosenNilaiState {}

class DosenNilaiLoading extends DosenNilaiState {}

class DosenNilaiSubmitting extends DosenNilaiState {}

class DosenNilaiLoaded extends DosenNilaiState {
  final List<NilaiKelas> nilaiList;
  
  const DosenNilaiLoaded(this.nilaiList);
  
  @override
  List<Object?> get props => [nilaiList];
}

class DosenNilaiSuccess extends DosenNilaiState {
  final String message;
  
  const DosenNilaiSuccess(this.message);
  
  @override
  List<Object?> get props => [message];
}

class DosenNilaiBulkSuccess extends DosenNilaiState {
  final String message;
  final int successCount;
  final int failedCount;
  
  const DosenNilaiBulkSuccess(this.message, this.successCount, this.failedCount);
  
  @override
  List<Object?> get props => [message, successCount, failedCount];
}

class DosenNilaiError extends DosenNilaiState {
  final String message;
  
  const DosenNilaiError(this.message);
  
  @override
  List<Object?> get props => [message];
}

class GradingPolicyState extends DosenNilaiState {
  final GradingPolicyModel policy;
  final String? message;

  const GradingPolicyState(this.policy, {this.message});

  @override
  List<Object?> get props => [policy, message];
}
