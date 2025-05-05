import 'package:flutter/material.dart';
import 'package:workout_web/workout_cards.dart';
import 'package:workout_web/workouts.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

class WeeklyWorkoutPlan extends StatelessWidget {
  final bool isPhase1;

  const WeeklyWorkoutPlan({
    super.key,
    required this.isPhase1,
  });

  @override
  Widget build(BuildContext context) {
    final currentPhase = isPhase1 ? 'Phase 1' : 'Phase 2';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          currentPhase,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        WorkoutDayCard(
          day: 'Day 1',
          workoutType: isPhase1
              ? 'Lower Body + Cardio'
              : 'Lower Body + Cardio Intervals',
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => WorkoutDetailPage(
                  day: 'Day 1',
                  workoutType: isPhase1
                      ? 'Lower Body + Cardio'
                      : 'Lower Body + Cardio Intervals',
                  workouts: isPhase1 ? phase1Day1Workouts : phase2Day1Workouts,
                ),
              ),
            );
          },
        ),
        WorkoutDayCard(
          day: 'Day 2',
          workoutType: 'Upper Body + Core',
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => WorkoutDetailPage(
                  day: 'Day 2',
                  workoutType: 'Upper Body + Core',
                  workouts: isPhase1 ? phase1Day2Workouts : phase2Day2Workouts,
                ),
              ),
            );
          },
        ),
        WorkoutDayCard(
          day: 'Day 3',
          workoutType: 'Active Recovery',
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const ActiveRecoveryPage(),
              ),
            );
          },
        ),
        WorkoutDayCard(
          day: 'Day 4',
          workoutType:
              isPhase1 ? 'Full-Body Circuit' : 'Full-Body HIIT Circuit',
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => WorkoutDetailPage(
                  day: 'Day 4',
                  workoutType:
                      isPhase1 ? 'Full-Body Circuit' : 'Full-Body HIIT Circuit',
                  workouts: isPhase1 ? phase1Day4Workouts : phase2Day4Workouts,
                ),
              ),
            );
          },
        ),
        WorkoutDayCard(
          day: 'Day 5',
          workoutType:
              isPhase1 ? 'Mobility/Stretching' : 'Mobility + Balance Work',
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => WorkoutDetailPage(
                  day: 'Day 5',
                  workoutType: isPhase1
                      ? 'Mobility/Stretching'
                      : 'Mobility + Balance Work',
                  workouts: isPhase1 ? phase1Day5Workouts : phase2Day5Workouts,
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

class ActiveRecoveryPage extends StatelessWidget {
  const ActiveRecoveryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final recoveryActivities = [
      {
        'title': '30-minute walk',
        'description':
            'Take a 30-minute walk at a moderate pace. Focus on maintaining good posture and breathing deeply.',
      },
      {
        'title': 'Gentle yoga routine',
        'description':
            'A 20-minute beginner-friendly yoga routine focusing on stretching and relaxation.',
        'youtubeId': 'WVsCRJBP7Hs', // Sample ID, replace with actual
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Day 3: Active Recovery'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: recoveryActivities.length,
        itemBuilder: (context, index) {
          final activity = recoveryActivities[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            child: ExpansionTile(
              title: Text(
                activity['title']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(activity['description']!),
                      const SizedBox(height: 16),
                      if (activity['youtubeId'] != null)
                        AspectRatio(
                          aspectRatio: 16 / 9,
                          child: YoutubePlayer(
                            controller: YoutubePlayerController.fromVideoId(
                              videoId: activity['youtubeId']!,
                              params: const YoutubePlayerParams(
                                mute: false,
                                showControls: true,
                                showFullscreenButton: true,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
