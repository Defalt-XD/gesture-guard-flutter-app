// Import Flutter material package for UI components
import 'package:flutter/material.dart';
// Import the pedometer package for step counting
import 'package:pedometer/pedometer.dart';

// StepCounterPage is a stateful widget that displays the user's step count
class StepCounterPage extends StatefulWidget {
  const StepCounterPage({super.key});

  @override
  State<StepCounterPage> createState() => _StepCounterPageState();
}

// State class for StepCounterPage
class _StepCounterPageState extends State<StepCounterPage> {
  // Stream to listen for step count updates
  late Stream<StepCount> _stepCountStream;
  // Variable to store the current step count
  int _steps = 0;

  @override
  void initState() {
    super.initState();
    // Initialize the step count stream from the pedometer package
    _stepCountStream = Pedometer.stepCountStream;
    // Listen for step count updates and handle errors
    _stepCountStream.listen(_onStepCount).onError((error) {
      debugPrint("Step Count Error: $error"); // Log errors
    });
  }

  // Callback for when a new step count event is received
  void _onStepCount(StepCount event) {
    setState(() {
      _steps = event.steps;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Build the UI with an AppBar and the current step count
    return Scaffold(
      appBar: AppBar(title: const Text('Step Counter')),
      body: Center(
        child:
            Text('Steps Taken: $_steps', style: const TextStyle(fontSize: 30)),
      ),
    );
  }
}
