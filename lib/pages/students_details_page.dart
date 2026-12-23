
import 'package:flutter/material.dart';

class StudentsDetailsPage extends StatelessWidget {
  const StudentsDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Students Details'),
      ),
      body: const Center(
        child: Text(
          'Students Details',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
