class HomeScreenModel {
  String hosptialname;
  String phone;
  String email;
  String mainLocationName;
  String locationDescription;
  int doctorNumbers;
  int beds;

  HomeScreenModel({
    required this.hosptialname,
    required this.phone,
    required this.email,
    required this.mainLocationName,
    required this.locationDescription,
    required this.doctorNumbers,
    required this.beds,
  });

  List <Map <String,String>> doctors = [
      {'name': 'Dr.Ahmed', 'specialty': 'Cardiology', 'image': ''},
      {'name': 'Dr.Sarah Mohamed', 'specialty': 'Pediartics', 'image': ''},
      {'name': 'Dr.Khaled', 'specialty': 'Bones', 'image': ''},
    ];

}
