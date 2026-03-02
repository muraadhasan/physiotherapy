import 'dart:async';
import 'package:flutter/material.dart';
import 'result_screen.dart';
import '../services/api_service.dart';

class LiveMonitorScreen extends StatefulWidget {
  final String exerciseName;
  const LiveMonitorScreen({super.key, required this.exerciseName});

  @override
  State<LiveMonitorScreen> createState() => _LiveMonitorScreenState();
}

class _LiveMonitorScreenState extends State<LiveMonitorScreen> {
  double angle = 0;
  int reps = 0;
  int correctCount = 0;
  String status = "Waiting...";
  String lastPrediction = "";
  Timer? timer;

  @override
  void initState() {
    super.initState();
    startSimulation();
  }

  void startSimulation() {
    timer = Timer.periodic(const Duration(seconds: 1), (t) async {

      // Simulate movement
      setState(() {
        angle = (angle + 10) % 120;
      });

      try {
        final prediction = await ApiService.predictExercise(
          List.generate(42, (index) => 0.0),
        );

        setState(() {
          status = prediction;
          lastPrediction = prediction;
        });

        // Count rep only when cycle completes
        if (angle == 0) {
          reps++;

          // Count correct only ONCE per rep
          if (lastPrediction == "Correct Exercise") {
            correctCount++;
          }
        }

      } catch (e) {
        setState(() {
          status = "Connection Error";
        });
      }
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isCorrect = status == "Correct Exercise";

    return Scaffold(
      appBar: AppBar(title: Text(widget.exerciseName)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              "Live Monitoring",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            Text(
              "Joint Angle: ${angle.toStringAsFixed(1)}°",
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 10),

            Text(
              "Repetitions: $reps",
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),

            Icon(
              isCorrect ? Icons.check_circle : Icons.error,
              color: isCorrect ? Colors.green : Colors.red,
              size: 100,
            ),
            const SizedBox(height: 10),

            Text(
              "Status: $status",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: isCorrect ? Colors.green : Colors.red,
              ),
            ),

            const Spacer(),

            ElevatedButton(
              child: const Text("Finish Exercise"),
              onPressed: () {
                timer?.cancel();

                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ResultScreen(
                      exerciseName: widget.exerciseName,
                      reps: reps,
                      correctCount: correctCount,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}