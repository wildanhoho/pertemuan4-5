import 'package:flutter/material.dart';
import '../models/quest.dart';
import 'quest_card.dart';

class QuestList extends StatelessWidget {
  final List<Quest> quests;

  const QuestList({super.key, required this.quests});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
      itemCount: quests.length,
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        return QuestCard(quest: quests[index]);
      },
    );
  }
}
