import 'package:equatable/equatable.dart';
import '../../domain/entities/tagihan.dart';

abstract class TagihanEvent extends Equatable {
  const TagihanEvent();

  @override
  List<Object?> get props => [];
}

class LoadTagihan extends TagihanEvent {
  const LoadTagihan();
}

class LoadPembayaranHistory extends TagihanEvent {
  const LoadPembayaranHistory();
}

// Admin Events
class LoadAllTagihan extends TagihanEvent {
  const LoadAllTagihan();
}

class CreateTagihan extends TagihanEvent {
  final Tagihan tagihan;
  const CreateTagihan(this.tagihan);
  
  @override
  List<Object?> get props => [tagihan];
}

class UpdateTagihan extends TagihanEvent {
  final Tagihan tagihan;
  const UpdateTagihan(this.tagihan);
  
  @override
  List<Object?> get props => [tagihan];
}

class DeleteTagihan extends TagihanEvent {
  final int id;
  const DeleteTagihan(this.id);
  
  @override
  List<Object?> get props => [id];
}

class LoadAllPembayaran extends TagihanEvent {
  const LoadAllPembayaran();
}

class VerifyPembayaran extends TagihanEvent {
  final int id;
  final bool isApproved;
  const VerifyPembayaran(this.id, this.isApproved);
  
  @override
  List<Object?> get props => [id, isApproved];
}
