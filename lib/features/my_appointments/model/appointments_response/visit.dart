class Visit {
  int? id;
  String? diagnosis;
  dynamic prescriptionPath;
  List<dynamic>? labTests;
  List<dynamic>? radiologyTests;

  Visit({
    this.id,
    this.diagnosis,
    this.prescriptionPath,
    this.labTests,
    this.radiologyTests,
  });

  factory Visit.fromJson(Map<String, dynamic> json) => Visit(
    id: json['id'] as int?,
    diagnosis: json['diagnosis'] as String?,
    prescriptionPath: json['prescriptionPath'] as dynamic,
    labTests: json['labTests'] as List<dynamic>?,
    radiologyTests: json['radiologyTests'] as List<dynamic>?,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'diagnosis': diagnosis,
    'prescriptionPath': prescriptionPath,
    'labTests': labTests,
    'radiologyTests': radiologyTests,
  };
}
