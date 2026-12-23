
import 'package:flutter/material.dart';

class StudentsDetailsPage extends StatefulWidget {
  const StudentsDetailsPage({super.key});

  @override
  State<StudentsDetailsPage> createState() =>
      _StudentsDetailsPageState();
}

class _StudentsDetailsPageState extends State<StudentsDetailsPage> {
  final firstName = TextEditingController();
  final lastName = TextEditingController();

  String? department;
  String? gender;

  List<Map<String, String>> students = [];

  void submit() {
    if (firstName.text.isEmpty ||
        lastName.text.isEmpty ||
        department == null ||
        gender == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Fill all fields')),
      );
      return;
    }

    setState(() {
      students.add({
        'name': '${firstName.text} ${lastName.text}',
        'department': department!,
        'gender': gender!,
      });

      firstName.clear();
      lastName.clear();
      department = null;
      gender = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Students Details')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: firstName,
            decoration: const InputDecoration(
              labelText: 'First Name',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: lastName,
            decoration: const InputDecoration(
              labelText: 'Last Name',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 10),

          DropdownButtonFormField<String>(
            value: department,
            decoration: const InputDecoration(
              labelText: 'Select Department',
              border: OutlineInputBorder(),
            ),
            items: ['BCA', 'BBA', 'BIT', 'BBS']
                .map((d) => DropdownMenuItem(
                      value: d,
                      child: Text(d),
                    ))
                .toList(),
            onChanged: (v) => setState(() => department = v),
          ),

          const SizedBox(height: 10),
          const Text('Select Gender'),

          ...['Male', 'Female', 'Other'].map(
            (g) => RadioListTile<String>(
              title: Text(g),
              value: g,
              groupValue: gender,
              onChanged: (v) => setState(() => gender = v),
            ),
          ),

          ElevatedButton(
            onPressed: submit,
            child: const Text('Submit'),
          ),

          const SizedBox(height: 15),
          const Text(
            'Student Records',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          ...students.asMap().entries.map((e) => Card(
                child: ListTile(
                  title: Text(e.value['name']!),
                  subtitle: Text(
                    '${e.value['department']} - ${e.value['gender']}',
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => setState(
                      () => students.removeAt(e.key),
                    ),
                  ),
                ),
              )),
        ],
      ),
    );
  }

  @override
  void dispose() {
    firstName.dispose();
    lastName.dispose();
    super.dispose();
  }
}
