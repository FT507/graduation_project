class Api {
  int? status;
  String? message;

  Api({this.status, this.message});

  factory Api.fromJson(Map<String, dynamic> json) =>
      Api(status: json['status'] as int?, message: json['message'] as String?);

  Map<String, dynamic> toJson() => {'status': status, 'message': message};
}
