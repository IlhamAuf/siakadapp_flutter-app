import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/get_pembayaran.dart';
import 'pembayaran_event.dart';
import 'pembayaran_state.dart';

@injectable
class PembayaranBloc extends Bloc<PembayaranEvent, PembayaranState> {
  final GetPembayaran getPembayaran;

  PembayaranBloc({
    required this.getPembayaran,
  }) : super(PembayaranInitial()) {
    on<GetPembayaranList>(_onGetPembayaranList);
  }

  Future<void> _onGetPembayaranList(GetPembayaranList event, Emitter<PembayaranState> emit) async {
    emit(PembayaranLoading());
    final result = await getPembayaran(NoParams());
    result.fold(
      (failure) => emit(PembayaranError(failure.message)),
      (pembayaranList) => emit(PembayaranLoaded(pembayaranList)),
    );
  }
}
