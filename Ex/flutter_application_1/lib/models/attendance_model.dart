class AttendanceModel {
  int totalClasses;
  int attendedClasses;

  AttendanceModel({required this.totalClasses, required this.attendedClasses});

  double getPercentage() {
    if (totalClasses == 0) return 0;
    return (attendedClasses / totalClasses) * 100;
  }
}