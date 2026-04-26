import 'dart:convert';

import 'package:graduation/core/api/api_constants.dart';
import 'package:graduation/features/booking_visit/model/doctors_response/doctors_response.dart';
import 'package:graduation/features/doctor_details/model/schedules_response.dart';
import 'package:http/http.dart' as http;

class ApiServices {
  Future<List<DoctorsResponse>> getAllDoctors() async {
    final uri = Uri.parse('${ApiConstants.baseUrl}${ApiConstants.doctorEndpoint}');
    final response = await http.get(uri);
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('Failed to load doctors: ${response.statusCode}');
    }

    final decoded = jsonDecode(response.body);
    final doctorsJson = decoded is Map<String, dynamic> ? decoded['data'] : null;
    if (doctorsJson is! List) {
      throw Exception('Unexpected doctors response format');
    }

    return doctorsJson
        .whereType<Map<String, dynamic>>()
        .map(DoctorsResponse.fromJson)
        .toList();
  }

  Future getSchedules(String doctorId) async {
    final uri = Uri.parse(
      '${ApiConstants.baseUrl}${ApiConstants.doctorScheduleEndpoint}$doctorId',
    );
    final response = await http.get(uri);
    final decoded = jsonDecode(response.body);
    final scheduleJson = decoded is Map<String, dynamic> ? decoded['data'] : null;
    if (scheduleJson is! Map<String, dynamic>) {
      throw Exception('Unexpected schedule response format');
    }
    return SchedulesResponse.fromJson(scheduleJson);
  }

  // Future postAppointment () async{
  //   Uri uri = Uri.https(
  //     ApiConstants.baseUrl,
  //     ApiConstants.appointmentEndpoint,
  //   );
  // }

  // Future deleteAppointment () async{
  //   Uri uri = Uri.https(
  //     ApiConstants.baseUrl,
  //     ApiConstants.appointmentEndpoint,
  //   );
  // }
}
