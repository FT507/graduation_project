import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:graduation/features/appointments_ticket/data/next_appointment_storage.dart';
import 'package:graduation/features/my_appointments/model/my_appointment_entry.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MyAppointmentsStorage {
  static const _key = 'my_appointments_v1';

  static final ValueNotifier<List<MyAppointmentEntry>> entries =
      ValueNotifier<List<MyAppointmentEntry>>([]);

  static List<MyAppointmentEntry> _defaultList() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return [
      MyAppointmentEntry(
        id: 'a1',
        doctorName: 'Dr. Mohamed El-Kady',
        specialty: 'Consultant Cardiologist',
        isConfirmed: true,
        at: today.add(const Duration(hours: 18, minutes: 30)),
      ),
      MyAppointmentEntry(
        id: 'a2',
        doctorName: 'Dr. Sarah El-Menshawy',
        specialty: 'Pediatric Specialist',
        isConfirmed: true,
        at: today.add(const Duration(days: 2)).add(const Duration(hours: 11)),
      ),
      MyAppointmentEntry(
        id: 'a3',
        doctorName: 'Dr. Hany Shaker',
        specialty: 'Orthopedic Consultant',
        isConfirmed: false,
        at: today.add(const Duration(days: 4)).add(const Duration(hours: 20)),
      ),
    ];
  }

  static Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null) {
      await _persist(_defaultList());
      return;
    }
    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      entries.value = decoded
          .map(
            (e) => MyAppointmentEntry.fromJson(
              Map<String, dynamic>.from(e as Map),
            ),
          )
          .toList();
    } catch (_) {
      await _persist(_defaultList());
    }
  }

  static Future<void> _persist(List<MyAppointmentEntry> list) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _key,
      jsonEncode(list.map((e) => e.toJson()).toList()),
    );
    entries.value = list;
  }

  static Future<void> add(MyAppointmentEntry entry) async {
    final list = [...entries.value, entry];
    await _persist(list);
  }

  static Future<void> remove(String id) async {
    final next = entries.value.where((e) => e.id != id).toList(growable: false);
    await _persist(next);
    final dash = NextAppointmentStorage.current.value;
    if (dash != null && dash.bookingId == id) {
      await NextAppointmentStorage.clear();
    }
  }
}
