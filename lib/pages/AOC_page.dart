
import 'package:flutter/material.dart';

class AOCPage extends StatefulWidget {
  const AOCPage({super.key});

  @override
  State<AOCPage> createState() => _AOCPageState();
}

class _AOCPageState extends State<AOCPage> {
  final radiusController = TextEditingController();
  double area = 0;

  void calculateArea() {
    double radius = double.parse(radiusController.text);

    setState(() {
      area = 3.14 * radius * radius;
    });
  }

  @override
  void dispose() {
    radiusController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Area of Circle'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: radiusController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Enter Radius',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: calculateArea,
              child: const Text('Calculate Area'),
            ),
            const SizedBox(height: 20),
            Text('Area = $area'),
          ],
        ),
      ),
    );
  }
}
