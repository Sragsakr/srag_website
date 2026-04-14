import '../models/project.dart';

class FilterService {
  static List<Project> filterProjectsByCategory(
    List<Project> projects,
    String? category,
  ) {
    if (category == null || category.isEmpty) {
      return projects;
    }
    return projects.where((p) => p.category.toLowerCase() == category.toLowerCase()).toList();
  }

  static List<Project> filterProjectsBySkill(
    List<Project> projects,
    String? skill,
  ) {
    if (skill == null || skill.isEmpty) {
      return projects;
    }
    return projects
        .where((p) => p.skills.any((s) => s.toLowerCase() == skill.toLowerCase()))
        .toList();
  }

  static List<Project> sortProjects(
    List<Project> projects,
    SortOption sortOption,
  ) {
    final sorted = List<Project>.from(projects);
    switch (sortOption) {
      case SortOption.recent:
        sorted.sort((a, b) => b.launchDate.compareTo(a.launchDate));
      case SortOption.oldest:
        sorted.sort((a, b) => a.launchDate.compareTo(b.launchDate));
      case SortOption.alphabetical:
        sorted.sort((a, b) => a.name.compareTo(b.name));
      case SortOption.reverseAlphabetical:
        sorted.sort((a, b) => b.name.compareTo(a.name));
    }
    return sorted;
  }

  static List<String> getUniqueCategories(List<Project> projects) {
    final categories = <String>{};
    for (final project in projects) {
      categories.add(project.category);
    }
    return categories.toList()..sort();
  }

  static List<String> getUniqueSkills(List<Project> projects) {
    final skills = <String>{};
    for (final project in projects) {
      skills.addAll(project.skills);
    }
    return skills.toList()..sort();
  }
}

enum SortOption {
  recent,
  oldest,
  alphabetical,
  reverseAlphabetical,
}

extension SortOptionLabel on SortOption {
  String get label {
    switch (this) {
      case SortOption.recent:
        return 'Recently Launched';
      case SortOption.oldest:
        return 'Oldest First';
      case SortOption.alphabetical:
        return 'A - Z';
      case SortOption.reverseAlphabetical:
        return 'Z - A';
    }
  }
}
