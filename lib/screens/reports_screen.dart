import 'dart:ui';

import 'package:flutter/material.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  _ReportsScreenState createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  List<String> reports = []; // Initial empty list of reports

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;
    final double screenWidth = screenSize.width;
    final double screenHeight = screenSize.height;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/Background.jpg'),
            fit: BoxFit.fitHeight,
          ),
        ),
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: 15.0,
            sigmaY: 15.0,
          ),
          child: Padding(
            padding: const EdgeInsets.only(top: 70.0, bottom: 50.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(25.0),
              child: Center(
                child: Container(
                  height: screenHeight * 0.85,
                  width: screenWidth * 0.9,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25.0),
                    border: Border.all(width: 2.0, color: Colors.white30),
                    color: Colors.white.withOpacity(0.2),
                  ),
                  child: Column(
                    children: [
                      // List of Reports
                      Expanded(
                        child: reports.isEmpty
                            ? const Center(
                                child: Text(
                                  'No reports sent yet',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                  ),
                                ),
                              )
                            : ListView.builder(
                                itemCount: reports.length,
                                itemBuilder: (context, index) {
                                  return ListTile(
                                    title: Text(
                                      reports[index],
                                      style: const TextStyle(color: Colors.white),
                                    ),
                                    tileColor: Colors.black.withOpacity(0.3),
                                    contentPadding: const EdgeInsets.symmetric(
                                        vertical: 8.0, horizontal: 16.0),
                                  );
                                },
                              ),
                      ),
                      // Floating Action Button
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Align(
                          alignment: Alignment.bottomRight,
                          child: FloatingActionButton(
                            onPressed: () {
                              _createNewReport(context);
                            },
                            tooltip: 'Create Report',
                            backgroundColor:
                                Colors.white,
                            child: const Icon(Icons.add), // Customize button color
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _createNewReport(BuildContext context) {
    // Navigate to the ReportDetailsScreen to create a new report.
    // Navigator.push(
    //   context,
    //   MaterialPageRoute(
    //     builder: (BuildContext context) => const ReportDetailsScreen(),
    //   ),
    // );
  }
}
