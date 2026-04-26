import 'api.dart';
import 'result.dart';

class AppointmentsResponse {
  Api? api;
  List<Result>? result;

  AppointmentsResponse({this.api, this.result});

  factory AppointmentsResponse.fromJson(Map<String, dynamic> json) {
    return AppointmentsResponse(
      api: json['api'] == null
          ? null
          : Api.fromJson(json['api'] as Map<String, dynamic>),
      result: (json['result'] as List<dynamic>?)
          ?.map((e) => Result.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'api': api?.toJson(),
    'result': result?.map((e) => e.toJson()).toList(),
  };
}
