class DashboardModel {
  String patientName;
  String? patientImage;
  

  DashboardModel({required this.patientName, this.patientImage});

  List recentActivity = ["Lab Results", "Pharmacy", "Book Visit"];
}
