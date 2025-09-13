import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class OperatorSignInScreen extends StatefulWidget {
  const OperatorSignInScreen({super.key});

  @override
  State<OperatorSignInScreen> createState() => _OperatorSignInScreenState();
}

class _OperatorSignInScreenState extends State<OperatorSignInScreen> {
  final phoneController = TextEditingController();
  final smsController = TextEditingController();

  String _verificationId = "";
  bool _codeSent = false;
  bool _loading = false;

  Future<void> _getSmsCode() async {
    setState(() => _loading = true);

    await FirebaseAuth.instance.verifyPhoneNumber(
      phoneNumber: phoneController.text.trim(),
      timeout: const Duration(seconds: 60),
      verificationCompleted: (PhoneAuthCredential credential) async {
        // Auto sign-in for some devices
        await FirebaseAuth.instance.signInWithCredential(credential);
      },
      verificationFailed: (FirebaseAuthException e) {
        setState(() => _loading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Verification failed: ${e.message}")),
        );
      },
      codeSent: (String verificationId, int? resendToken) {
        setState(() {
          _loading = false;
          _codeSent = true;
          _verificationId = verificationId;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("SMS code sent!")),
        );
      },
      codeAutoRetrievalTimeout: (String verificationId) {
        _verificationId = verificationId;
      },
    );
  }

  Future<void> _verifyCode() async {
    try {
      final credential = PhoneAuthProvider.credential(
        verificationId: _verificationId,
        smsCode: smsController.text.trim(),
      );

      await FirebaseAuth.instance.signInWithCredential(credential);

      // After successful login → go to Operator Main
      Navigator.pushReplacementNamed(context, '/operatorMain');
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Invalid code: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B3D91),
        title: const Text("Operator Login"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 30),

            // Phone input
            TextField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: "Phone Number (+63...)",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.phone),
              ),
            ),
            const SizedBox(height: 16),

            if (_codeSent)
              TextField(
                controller: smsController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Enter SMS Code",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.message),
                ),
              ),

            const SizedBox(height: 24),

            _loading
                ? const Center(child: CircularProgressIndicator())
                : !_codeSent
                ? ElevatedButton(
              onPressed: _getSmsCode,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0B3D91),
                minimumSize: const Size(double.infinity, 48),
              ),
              child: const Text("GET SMS CODE"),
            )
                : ElevatedButton(
              onPressed: _verifyCode,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0B3D91),
                minimumSize: const Size(double.infinity, 48),
              ),
              child: const Text("VERIFY CODE"),
            ),
          ],
        ),
      ),
    );
  }
}
