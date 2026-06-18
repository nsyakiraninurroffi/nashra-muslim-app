import 'package:flutter/material.dart';
import '../model/shalat_schedule_response.dart';
import '../repository/shalat_repository.dart';
import 'dart:async';
import 'package:intl/intl.dart';
import 'package:geolocator/geolocator.dart';

class ShalatViewModel extends ChangeNotifier {
  final ShalatRepository _repo;
  ShalatViewModel(this._repo);

  bool _isLoading = false;
  String? _error;
  List<ShalatDaySchedule> _schedules = [];
  ShalatDaySchedule? _todaySchedule;
  String _currentPrayer = '';
  String _nextPrayer = '';
  String _nextPrayerTime = '';
  Duration _countdown = Duration.zero;
  Timer? _timer;

  bool get isLoading => _isLoading;
  String? get error => _error;
  List<ShalatDaySchedule> get schedules => _schedules;
  ShalatDaySchedule? get todaySchedule => _todaySchedule;
  String get currentPrayer => _currentPrayer;
  String get nextPrayer => _nextPrayer;
  String get nextPrayerTime => _nextPrayerTime;
  Duration get countdown => _countdown;

  // Called from Home page on init
  Future<void> getJadwalShalat() async {
    _isLoading = true;
    notifyListeners();

    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (serviceEnabled) {
        LocationPermission permission = await Geolocator.checkPermission();
        if (permission == LocationPermission.denied) {
          permission = await Geolocator.requestPermission();
        }
      }
    } catch (e) {
      debugPrint('Location error: $e');
    }

    final now = DateTime.now();
    await fetchMonthlySchedule(
      cityId: 1206,
      year: now.year,
      month: now.month,
    );
  }

  Future<void> fetchMonthlySchedule({
    required int cityId,
    required int year,
    required int month,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final res = await _repo.getMonthlySchedule(
        cityId: cityId,
        year: year,
        month: month,
      );
      _schedules = res.schedule;
      _updateTodaySchedule();
    } catch (e) {
      _error = e.toString();
      _schedules = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void _updateTodaySchedule() {
    final now = DateTime.now();
    final todayStr = DateFormat('d').format(now);
    try {
      _todaySchedule = _schedules.firstWhere(
        (s) {
          // API returns tanggal like "2025-01-05", parse the day
          final parts = s.tanggal.split('-');
          if (parts.length >= 3) {
            return int.tryParse(parts[2]) == now.day;
          }
          return false;
        },
        orElse: () => _schedules.isNotEmpty ? _schedules[now.day - 1 < _schedules.length ? now.day - 1 : 0] : ShalatDaySchedule(tanggal: '', imsak: '--:--', subuh: '--:--', terbit: '--:--', dhuha: '--:--', dzuhur: '--:--', ashar: '--:--', maghrib: '--:--', isya: '--:--'),
      );
      _detectCurrentPrayer();
      _startCountdown();
    } catch (e) {
      debugPrint('Error finding today schedule: $e');
    }
  }

  void _detectCurrentPrayer() {
    if (_todaySchedule == null) return;

    final now = TimeOfDay.now();
    final prayers = [
      {'name': 'Imsak',   'time': _todaySchedule?.imsak ?? '--:--'},
      {'name': 'Subuh',   'time': _todaySchedule?.subuh ?? '--:--'},
      {'name': 'Terbit',  'time': _todaySchedule?.terbit ?? '--:--'},
      {'name': 'Dhuha',   'time': _todaySchedule?.dhuha ?? '--:--'},
      {'name': 'Dzuhur',  'time': _todaySchedule?.dzuhur ?? '--:--'},
      {'name': 'Ashar',   'time': _todaySchedule?.ashar ?? '--:--'},
      {'name': 'Maghrib', 'time': _todaySchedule?.maghrib ?? '--:--'},
      {'name': 'Isya',    'time': _todaySchedule?.isya ?? '--:--'},
    ];

    TimeOfDay? currentTime;
    String currentName = 'Isya';
    String nextName = 'Subuh';
    String nextTime = _todaySchedule?.subuh ?? '--:--';

    for (int i = 0; i < prayers.length; i++) {
      final t = _parseTime(prayers[i]['time'] as String);
      if (t == null) continue;
      if (_isAfter(now, t)) {
        currentName = prayers[i]['name'] as String;
        currentTime = t;
        if (i + 1 < prayers.length) {
          nextName = prayers[i + 1]['name'] as String;
          nextTime = prayers[i + 1]['time'] as String;
        }
      }
    }

    _currentPrayer = currentName;
    _nextPrayer = nextName;
    _nextPrayerTime = nextTime;
    notifyListeners();
  }

  void _startCountdown() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      _updateCountdown();
    });
    _updateCountdown();
  }

  void _updateCountdown() {
    final now = DateTime.now();
    final nextT = _parseTime(_nextPrayerTime);
    if (nextT == null) return;

    var target = DateTime(now.year, now.month, now.day, nextT.hour, nextT.minute);
    if (target.isBefore(now)) {
      target = target.add(const Duration(days: 1));
    }
    _countdown = target.difference(now);
    notifyListeners();
  }

  TimeOfDay? _parseTime(String t) {
    if (t.isEmpty || t == '--:--') return null;
    final parts = t.split(':');
    if (parts.length < 2) return null;
    return TimeOfDay(
      hour: int.tryParse(parts[0]) ?? 0,
      minute: int.tryParse(parts[1]) ?? 0,
    );
  }

  bool _isAfter(TimeOfDay now, TimeOfDay other) {
    if (now.hour > other.hour) return true;
    if (now.hour == other.hour && now.minute >= other.minute) return true;
    return false;
  }

  String get countdownFormatted {
    final h = _countdown.inHours;
    final m = _countdown.inMinutes % 60;
    final s = _countdown.inSeconds % 60;
    return '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}