
import 'package:flutter/material.dart';

class SIPPage extends StatefulWidget {
  const SIPPage({super.key});

  @override
  State<SIPPage> createState() => _SIPPageState();
}

class _SIPPageState extends State<SIPPage> {
  final principalController = TextEditingController();
  final rateController = TextEditingController();
  final timeController = TextEditingController();

  double interest = 0;

  void calculateInterest() {
    double p = double.parse(principalController.text);
    double r = double.parse(rateController.text);
    double t = double.parse(timeController.text);

    setState(() {
      interest = (p * r * t) / 100;
    });
  }

  @override
  void dispose() {
    principalController.dispose();
    rateController.dispose();
    timeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Simple Interest')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: principalController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Principal Amount',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: rateController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Rate (%)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: timeController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Time (Years)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: calculateInterest,
              child: const Text('Calculate Interest'),
            ),
            const SizedBox(height: 20),
            Text('Simple Interest = $interest'),
          ],
        ),
      ),
    );
  }
}
