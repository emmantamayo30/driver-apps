import 'package:flutter/material.dart';

class OperatorLoginScreen extends StatelessWidget {
  const OperatorLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController activationController = TextEditingController();

    return Scaffold(
      backgroundColor: const Color(0xFF0B3D91),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),

            // Logo
            Image.asset('assets/Trikego.png', height: 80),

            const SizedBox(height: 20),
            const Text(
              "Enter your Activation Code",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),

            const Spacer(),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 6)],
              ),
              child: Column(
                children: [
                  TextField(
                    controller: activationController,
                    decoration: const InputDecoration(
                      hintText: "Enter Activation Code",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),

                  ElevatedButton(
                    onPressed: () {
                      if (activationController.text == "1234") {
                        Navigator.pushReplacementNamed(
                            context, '/operatorMain');
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text("Invalid Activation Code")),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0B3D91),
                      minimumSize: const Size(double.infinity, 48),
                    ),
                    child: const Text("ACTIVATE"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
