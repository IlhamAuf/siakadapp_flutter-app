import 'package:flutter_bloc/flutter_bloc.dart';
import 'pembayaran_event.dart';
import 'pembayaran_state.dart';

class PembayaranBloc extends Bloc<PembayaranEvent, PembayaranState> {
  PembayaranBloc() : super(const PembayaranState());
}
