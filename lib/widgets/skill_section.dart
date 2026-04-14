import 'package:flutter/material.dart';
import '../models/skill.dart';
import 'skill_badge.dart';

class SkillSection extends StatelessWidget {
  final String category;
  final List<Skill> skills;
  final Set<String> selectedSkillIds;
  final ValueChanged<String> onSkillSelected;

  const SkillSection({
    super.key,
    required this.category,
    required this.skills,
    required this.selectedSkillIds,
    required this.onSkillSelected,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text(
            category,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: skills.map((skill) {
              return SkillBadge(
                skill: skill,
                isSelected: selectedSkillIds.contains(skill.id),
                onTap: () => onSkillSelected(skill.id),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
