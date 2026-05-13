import 'package:flutter/material.dart';
import '../models/quest.dart';
import '../widgets/header_quest.dart';
import '../widgets/quest_list.dart';

class QuestPage extends StatelessWidget {
  final String title;
  final String subtitle;
  final List<Quest> quests;

  const QuestPage({
    super.key,
    required this.title,
    required this.subtitle,
    required this.quests,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7FB),
      body: SafeArea(
        child: Column(
          children: [
            HeaderQuest(title: title, subtitle: subtitle),
            Expanded(child: QuestList(quests: quests)),
          ],
        ),
      ),
    );
  }
}
