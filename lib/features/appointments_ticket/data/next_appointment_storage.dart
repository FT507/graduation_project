import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:graduation/features/appointments_ticket/model/next_appointment.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NextAppointmentStorage {
  static const _key = 'next_appointment_v1';

  static final ValueNotifier<NextAppointment?> current =
      ValueNotifier<NextAppointment?>(null);

  static Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null || raw.isEmpty) {
      current.value = null;
      return;
    }
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      current.value = NextAppointment.fromJson(map);
    } catch (_) {
      current.value = null;
    }
  }

  static Future<void> save(NextAppointment appointment) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, jsonEncode(appointment.toJson()));
    current.value = appointment;
  }

  static Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
    current.value = null;
  }
}
