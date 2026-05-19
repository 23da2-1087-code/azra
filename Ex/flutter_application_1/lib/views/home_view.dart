import 'package:flutter/material.dart';
import '../viewmodels/attendance_viewmodel.dart';

class HomeView extends StatefulWidget {
  @override
  _HomeViewState createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final totalController = TextEditingController();
  final attendedController = TextEditingController();

  String result = "";

  AttendanceViewModel viewModel = AttendanceViewModel();

  void calculate() {
    int total = int.parse(totalController.text);
    int attended = int.parse(attendedController.text);

    setState(() {
      result = viewModel.calculateAttendance(total, attended);
    });
  }

  void reset() {
    totalController.clear();
    attendedController.clear();
    setState(() {
      result = "";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Attendance Calculator")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: totalController,
              decoration: InputDecoration(labelText: "Total Classes"),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: attendedController,
              decoration: InputDecoration(labelText: "Classes Attended"),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: calculate,
              child: Text("Calculate Attendance"),
            ),
            ElevatedButton(
              onPressed: reset,
              child: Text("Reset"),
            ),
            SizedBox(height: 20),
            Text(result, style: TextStyle(fontSize: 18))
          ],
        ),
      ),
    );
  }
}