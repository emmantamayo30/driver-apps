import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class QueueScreen extends StatelessWidget {
  const QueueScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser!;
    // later this could come from QR scan or operator selection
    const operatorId = "demo_operator";

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Queue',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection("queues")
            .doc(operatorId)
            .collection("drivers")
            .orderBy("timestamp")
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text(
                'No items in queue yet',
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),
            );
          }

          final docs = snapshot.data!.docs;

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: docs.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final driver = docs[index].data() as Map<String, dynamic>;
              final isMe = docs[index].id == user.uid;

              return ListTile(
                leading: CircleAvatar(
                  backgroundColor: isMe ? Colors.green : Colors.blue.shade900,
                  child: Text(
                    '${index + 1}',
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
                title: Text(
                  driver["driverName"] ?? "Driver ${index + 1}",
                  style: const TextStyle(fontSize: 16),
                ),
                subtitle: Text(driver["status"] ?? "Waiting…"),
                trailing: isMe
                    ? IconButton(
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () {
                    docs[index].reference.delete();
                  },
                )
                    : null,
              );
            },
          );
        },
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: () async {
                // Add yourself to the queue
                await FirebaseFirestore.instance
                    .collection("queues")
                    .doc(operatorId)
                    .collection("drivers")
                    .doc(user.uid)
                    .set({
                  "driverName": user.phoneNumber ?? "Unknown",
                  "status": "waiting",
                  "timestamp": FieldValue.serverTimestamp(),
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo.shade900,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'JOIN QUEUE',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
