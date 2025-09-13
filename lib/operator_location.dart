import 'package:flutter/material.dart';

class OperatorLocationScreen extends StatelessWidget {
  const OperatorLocationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final locationController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B3D91),
        title: const Text("Set Location"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 20),
            const Text(
              "Enter your tricycle terminal or location.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),

            TextField(
              controller: locationController,
              decoration: const InputDecoration(
                labelText: "Location",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.location_on_outlined),
              ),
            ),
            const SizedBox(height: 24),

            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/operatorMain');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0B3D91),
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text("Save & Continue"),
            ),
          ],
        ),
      ),
    );
  }
}
