import 'package:injectable/injectable.dart';

@lazySingleton
class MeetingService {
  final Map<int, int> _activeMeetings = {}; // jadwalId -> pertemuanKe

  void startMeeting(int jadwalId, int pertemuanKe) {
    _activeMeetings[jadwalId] = pertemuanKe;
  }

  void stopMeeting(int jadwalId) {
    _activeMeetings.remove(jadwalId);
  }

  int? getActiveMeeting(int jadwalId) {
    return _activeMeetings[jadwalId];
  }
}
