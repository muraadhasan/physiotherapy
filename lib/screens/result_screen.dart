import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'home_screen.dart';

class ResultScreen extends StatefulWidget {
  final String exerciseName;
  final int reps;
  final int correctCount;

  const ResultScreen({
    super.key,
    required this.exerciseName,
    required this.reps,
    required this.correctCount,
  });

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  late final double accuracy;
  bool isSaved = false;

  @override
  void initState() {
    super.initState();

    accuracy =
    widget.reps == 0 ? 0 : (widget.correctCount / widget.reps) * 100;

    saveSession();
  }

  Future<void> saveSession() async {
    try {
      await FirebaseFirestore.instance.collection('sessions').add({
        'exercise': widget.exerciseName,
        'reps': widget.reps,
        'correctReps': widget.correctCount,
        'accuracy': accuracy,
        'timestamp': FieldValue.serverTimestamp(),
      });

      setState(() {
        isSaved = true;
      });
    } catch (e) {
      // Optional: show error if needed
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Session Result")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              widget.exerciseName,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            Text("Total Reps: ${widget.reps}",
                style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 10),

            Text("Correct Reps: ${widget.correctCount}",
                style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 10),

            Text("Accuracy: ${accuracy.toStringAsFixed(1)}%",
                style: const TextStyle(fontSize: 18)),

            const SizedBox(height: 20),

            if (!isSaved)
              const CircularProgressIndicator()
            else
              const Text(
                "Session Saved",
                style: TextStyle(color: Colors.green),
              ),

            const SizedBox(height: 30),

            ElevatedButton(
              child: const Text("Back to Home"),
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const HomeScreen()),
                      (route) => false,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}