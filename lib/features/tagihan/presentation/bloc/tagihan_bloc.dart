import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/create_tagihan.dart';
import '../../domain/usecases/get_tagihan.dart';
import 'tagihan_event.dart';
import 'tagihan_state.dart';

@injectable
class TagihanBloc extends Bloc<TagihanEvent, TagihanState> {
  final GetTagihan getTagihan;
  final CreateTagihan createTagihan;

  TagihanBloc({
    required this.getTagihan,
    required this.createTagihan,
  }) : super(TagihanInitial()) {
    on<GetTagihanList>(_onGetTagihanList);
    on<CreateTagihanEvent>(_onCreateTagihan);
  }

  Future<void> _onGetTagihanList(GetTagihanList event, Emitter<TagihanState> emit) async {
    emit(TagihanLoading());
    final result = await getTagihan(NoParams());
    result.fold(
      (failure) => emit(TagihanError(failure.message)),
      (tagihanList) => emit(TagihanLoaded(tagihanList)),
    );
  }

  Future<void> _onCreateTagihan(CreateTagihanEvent event, Emitter<TagihanState> emit) async {
    emit(TagihanLoading());
    final result = await createTagihan(CreateTagihanParams(tagihan: event.tagihan));
    result.fold(
      (failure) => emit(TagihanError(failure.message)),
      (_) {
        emit(const TagihanSuccess('Tagihan berhasil dibuat'));
        add(GetTagihanList());
      },
    );
  }
}
