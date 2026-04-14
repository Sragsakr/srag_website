import '../models/skill.dart';

class SkillFilterService {
  static List<Skill> filterBySearch(List<Skill> skills, String query) {
    if (query.isEmpty) {
      return skills;
    }

    final lowerQuery = query.toLowerCase();
    return skills
        .where((skill) =>
            skill.name.toLowerCase().contains(lowerQuery) ||
            skill.category.toLowerCase().contains(lowerQuery) ||
            skill.description.toLowerCase().contains(lowerQuery))
        .toList();
  }

  static List<Skill> filterByCategory(List<Skill> skills, String? category) {
    if (category == null || category.isEmpty) {
      return skills;
    }
    return skills.where((skill) => skill.category.toLowerCase() == category.toLowerCase()).toList();
  }

  static List<Skill> filterByProficiency(List<Skill> skills, String? proficiency) {
    if (proficiency == null || proficiency.isEmpty) {
      return skills;
    }
    return skills.where((skill) => skill.proficiency.toLowerCase() == proficiency.toLowerCase()).toList();
  }

  static Map<String, List<Skill>> groupByCategory(List<Skill> skills) {
    final grouped = <String, List<Skill>>{};
    for (final skill in skills) {
      if (!grouped.containsKey(skill.category)) {
        grouped[skill.category] = [];
      }
      grouped[skill.category]!.add(skill);
    }
    return grouped;
  }

  static List<String> getUniqueCategories(List<Skill> skills) {
    final categories = <String>{};
    for (final skill in skills) {
      categories.add(skill.category);
    }
    return categories.toList()..sort();
  }

  static List<String> getUniqueProficiencies(List<Skill> skills) {
    const proficiencies = ['Expert', 'Advanced', 'Intermediate', 'Beginner'];
    return proficiencies
        .where((p) => skills.any((s) => s.proficiency == p))
        .toList();
  }

  static List<Skill> sortByProficiency(List<Skill> skills) {
    const proficiencyOrder = {'Expert': 0, 'Advanced': 1, 'Intermediate': 2, 'Beginner': 3};
    final sorted = List<Skill>.from(skills);
    sorted.sort((a, b) {
      final orderA = proficiencyOrder[a.proficiency] ?? 4;
      final orderB = proficiencyOrder[b.proficiency] ?? 4;
      return orderA.compareTo(orderB);
    });
    return sorted;
  }

  static List<Skill> sortByYearsOfExperience(List<Skill> skills) {
    final sorted = List<Skill>.from(skills);
    sorted.sort((a, b) => b.yearsOfExperience.compareTo(a.yearsOfExperience));
    return sorted;
  }
}
