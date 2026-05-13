import 'package:flutter/material.dart';
import 'models/quest.dart';
import 'pages/quest_page.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    final quests = <Quest>[
      const Quest(
        title: 'Morning Sprint',
        reward: '+50 XP',
        description: 'Complete a 10 minute warm-up run before 8 AM.',
      ),
      const Quest(
        title: 'Focus Mode',
        reward: '+120 Coins',
        description: 'Finish 3 focused tasks without switching apps.',
      ),
      const Quest(
        title: 'Team Support',
        reward: '+1 Badge',
        description: 'Send helpful feedback to a teammate today.',
      ),
      const Quest(
        title: 'Daily Review',
        reward: '+40 XP',
        description: 'Summarize what you learned in a short note.',
      ),
    ];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: QuestPage(
        title: 'Daily Quests',
        subtitle: 'Choose a quest and track your progress.',
        quests: quests,
      ),
    );
  }
}
