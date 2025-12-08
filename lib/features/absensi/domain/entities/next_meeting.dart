import 'package:equatable/equatable.dart';

class NextMeeting extends Equatable {
  final int krsId;
  final int lastPertemuan;
  final int nextPertemuan;
  final bool isEligible;
  final int maxPertemuan;
  final String info;

  const NextMeeting({
    required this.krsId,
    required this.lastPertemuan,
    required this.nextPertemuan,
    required this.isEligible,
    required this.maxPertemuan,
    required this.info,
  });

  @override
  List<Object?> get props => [
    krsId, 
    lastPertemuan, 
    nextPertemuan, 
    isEligible, 
    maxPertemuan, 
    info
  ];
}
