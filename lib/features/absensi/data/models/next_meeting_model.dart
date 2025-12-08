import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/next_meeting.dart';

part 'next_meeting_model.freezed.dart';
part 'next_meeting_model.g.dart';

@freezed
class NextMeetingModel with _$NextMeetingModel {
  const factory NextMeetingModel({
    @JsonKey(name: 'krs_id') required int krsId,
    @JsonKey(name: 'last_pertemuan') required int lastPertemuan,
    @JsonKey(name: 'next_pertemuan') required int nextPertemuan,
    @JsonKey(name: 'is_eligible') required bool isEligible,
    @JsonKey(name: 'max_pertemuan') required int maxPertemuan,
    required String info,
  }) = _NextMeetingModel;

  const NextMeetingModel._();

  factory NextMeetingModel.fromJson(Map<String, dynamic> json) =>
      _$NextMeetingModelFromJson(json);

  NextMeeting toEntity() {
    return NextMeeting(
      krsId: krsId,
      lastPertemuan: lastPertemuan,
      nextPertemuan: nextPertemuan,
      isEligible: isEligible,
      maxPertemuan: maxPertemuan,
      info: info,
    );
  }
}
