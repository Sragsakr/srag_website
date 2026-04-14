import 'package:flutter/material.dart';
import '../models/skill.dart';

class SkillBadge extends StatelessWidget {
  final Skill skill;
  final VoidCallback? onTap;
  final bool isSelected;

  const SkillBadge({
    super.key,
    required this.skill,
    this.onTap,
    this.isSelected = false,
  });

  Color _getProficiencyColor(BuildContext context, String proficiency) {
    switch (proficiency.toLowerCase()) {
      case 'expert':
        return Colors.green;
      case 'advanced':
        return Colors.blue;
      case 'intermediate':
        return Colors.orange;
      case 'beginner':
        return Colors.red;
      default:
        return Theme.of(context).colorScheme.primary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final proficiencyColor = _getProficiencyColor(context, skill.proficiency);
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: isSelected
            ? proficiencyColor.withValues(alpha: 0.2)
            : theme.colorScheme.surface,
          border: Border.all(
            color: isSelected ? proficiencyColor : theme.colorScheme.outline.withValues(alpha: 0.3),
            width: isSelected ? 2 : 1,
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              skill.name,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: proficiencyColor,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  skill.proficiency,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: proficiencyColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              '${skill.yearsOfExperience}y exp',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.outline,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
