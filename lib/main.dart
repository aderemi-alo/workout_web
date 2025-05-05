import 'package:flutter/material.dart';
import 'package:workout_web/workout_plan_display.dart';

void main() {
  runApp(const WorkoutApp());
}

class WorkoutApp extends StatelessWidget {
  const WorkoutApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Workout Planner',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Controller for page view
  final PageController _pageController = PageController(initialPage: 0);
  int _currentPhase = 1; // Track current phase (1 or 2)

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _switchPhase(int phase) {
    setState(() {
      _currentPhase = phase;
      _pageController.animateToPage(
        phase - 1,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ayo\'s Workout Plan'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        actions: [
          // Phase selector dropdown
          DropdownButton<int>(
            value: _currentPhase,
            onChanged: (int? newValue) {
              if (newValue != null) {
                _switchPhase(newValue);
              }
            },
            items: [
              DropdownMenuItem<int>(
                value: 1,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Text(
                    'Phase 1',
                    style: TextStyle(
                      color: Theme.of(context).textTheme.bodyLarge?.color,
                    ),
                  ),
                ),
              ),
              DropdownMenuItem<int>(
                value: 2,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Text(
                    'Phase 2',
                    style: TextStyle(
                      color: Theme.of(context).textTheme.bodyLarge?.color,
                    ),
                  ),
                ),
              ),
            ],
            underline: Container(), // Remove the underline
            icon: const Icon(Icons.fitness_center),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: PageView(
        controller: _pageController,
        onPageChanged: (index) {
          setState(() {
            _currentPhase = index + 1;
          });
        },
        children: [
          // Phase 1 Page
          SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Welcome back!',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Here\'s your workout plan for this week:',
                  style: TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 24),
                const WeeklyWorkoutPlan(isPhase1: true),
              ],
            ),
          ),
          // Phase 2 Page
          SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Welcome back!',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Here\'s your more advanced workout plan:',
                  style: TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 24),
                const WeeklyWorkoutPlan(isPhase1: false),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
