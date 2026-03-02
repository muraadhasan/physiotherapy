import 'package:flutter/material.dart';
import 'live_monitor_screen.dart';

class ExerciseSelectionScreen extends StatelessWidget {
  const ExerciseSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final exercises = [
      "Knee Flexion/Extension",
      "Elbow Flexion/Extension",
      "Squats",
      "Wrist Exercise",
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Select Exercise")),
      body: ListView.builder(
        itemCount: exercises.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              leading: const Icon(Icons.fitness_center),
              title: Text(exercises[index]),
              trailing: const Icon(Icons.arrow_forward),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => LiveMonitorScreen(exerciseName: exercises[index]),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}