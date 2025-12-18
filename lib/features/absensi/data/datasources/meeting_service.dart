import 'package:injectable/injectable.dart';

@lazySingleton
class MeetingService {
  // Map to store active meetings: jadwalId -> pertemuanKe
  final Map<int, int> _activeMeetings = {};

  // Start a meeting for a specific schedule (jadwal)
  void startMeeting(int jadwalId, int pertemuanKe) {
    _activeMeetings[jadwalId] = pertemuanKe;
    print('Meeting started for Jadwal ID: $jadwalId, Pertemuan: $pertemuanKe');
  }

  // Stop a meeting
  void stopMeeting(int jadwalId) {
    _activeMeetings.remove(jadwalId);
    print('Meeting stopped for Jadwal ID: $jadwalId');
  }

  // Check if a meeting is active and return the meeting number (pertemuanKe)
  // Returns null if no meeting is active
  int? getActiveMeeting(int jadwalId) {
    return _activeMeetings[jadwalId];
  }

  // Check if a meeting is active (boolean)
  bool isMeetingActive(int jadwalId) {
    return _activeMeetings.containsKey(jadwalId);
  }
}
