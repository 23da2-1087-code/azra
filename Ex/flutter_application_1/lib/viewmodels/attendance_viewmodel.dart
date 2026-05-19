import '../models/attendance_model.dart';

class AttendanceViewModel {
  String calculateAttendance(int total, int attended) {
    AttendanceModel model =
        AttendanceModel(totalClasses: total, attendedClasses: attended);

    double percentage = model.getPercentage();

    if (percentage >= 80) {
      return "Attendance: ${percentage.toStringAsFixed(1)}%\nEligible for Exam";
    } else {
      return "Attendance: ${percentage.toStringAsFixed(1)}%\nNot Eligible";
    }
  }
}