import 'package:flutter/material.dart';
import '../models/skill.dart';
import '../models/project.dart';
import '../services/data_loader.dart';
import '../services/skill_filter_service.dart';
import '../widgets/skill_filter.dart';
import '../widgets/skill_section.dart';

class SkillsScreen extends StatefulWidget {
  const SkillsScreen({super.key});

  @override
  State<SkillsScreen> createState() => _SkillsScreenState();
}

class _SkillsScreenState extends State<SkillsScreen> {
  late Future<List<Skill>> _skillsFuture;
  late Future<List<Project>> _projectsFuture;
  List<Skill> _allSkills = [];
  List<Skill> _filteredSkills = [];
  List<Project> _allProjects = [];
  String _searchQuery = '';
  final Set<String> _selectedSkillIds = {};

  @override
  void initState() {
    super.initState();
    _skillsFuture = _loadSkills();
    _projectsFuture = DataLoader().loadProjects();
  }

  Future<List<Skill>> _loadSkills() async {
    try {
      final skills = await DataLoader().loadSkills();
      final projects = await _projectsFuture;
      setState(() {
        _allSkills = skills;
        _allProjects = projects;
        _applyFilters();
      });
      return skills;
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error loading skills: $e')),
        );
      }
      return [];
    }
  }

  void _applyFilters() {
    _filteredSkills = _allSkills;

    // Apply search filter
    if (_searchQuery.isNotEmpty) {
      _filteredSkills = SkillFilterService.filterBySearch(
        _filteredSkills,
        _searchQuery,
      );
    }

    // Sort by proficiency
    _filteredSkills = SkillFilterService.sortByProficiency(_filteredSkills);
  }

  void _onSearchChanged(String query) {
    setState(() {
      _searchQuery = query;
      _applyFilters();
    });
  }

  void _onClearFilters() {
    setState(() {
      _searchQuery = '';
      _selectedSkillIds.clear();
      _applyFilters();
    });
  }

  void _onSkillSelected(String skillId) {
    setState(() {
      if (_selectedSkillIds.contains(skillId)) {
        _selectedSkillIds.remove(skillId);
      } else {
        _selectedSkillIds.add(skillId);
      }
    });
  }

  List<Project> _getProjectsForSkill(String skillId) {
    final skill = _allSkills.firstWhere(
      (s) => s.id == skillId,
      orElse: () => throw Exception('Skill not found'),
    );
    return _allProjects
        .where((p) => p.skills.contains(skill.name.toLowerCase()))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final categories = SkillFilterService.getUniqueCategories(_filteredSkills);
    final groupedSkills = SkillFilterService.groupByCategory(_filteredSkills);

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Technical Skills',
                  style: theme.textTheme.displayMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  '${_allSkills.length} skills | ${_allSkills.fold<int>(0, (sum, s) => sum + s.yearsOfExperience)} years combined',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.outline,
                  ),
                ),
              ],
            ),
          ),

          // Search filter
          SkillFilter(
            searchQuery: _searchQuery,
            onSearchChanged: _onSearchChanged,
            onClearFilters: _onClearFilters,
          ),
          const SizedBox(height: 16),

          // Selected skill projects (if any)
          if (_selectedSkillIds.isNotEmpty) ...[
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Projects using selected skills',
                style: theme.textTheme.headlineSmall,
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Wrap(
                spacing: 12,
                runSpacing: 12,
                children: _selectedSkillIds
                    .map((skillId) {
                      try {
                        final projects = _getProjectsForSkill(skillId);
                        return Text(
                          '${_allSkills.firstWhere((s) => s.id == skillId).name}: ${projects.length} projects',
                          style: theme.textTheme.bodySmall,
                        );
                      } catch (e) {
                        return const SizedBox.shrink();
                      }
                    })
                    .toList(),
              ),
            ),
            const SizedBox(height: 24),
          ],

          // Skills by category
          FutureBuilder<List<Skill>>(
            future: _skillsFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}'));
              }

              if (_filteredSkills.isEmpty) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      children: [
                        Icon(
                          Icons.search_off,
                          size: 48,
                          color: theme.colorScheme.outline,
                        ),
                        const SizedBox(height: 16),
                        Text('No skills match your search'),
                      ],
                    ),
                  ),
                );
              }

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: categories.map((category) {
                  final categorySkills = groupedSkills[category] ?? [];
                  return SkillSection(
                    category: category,
                    skills: categorySkills,
                    selectedSkillIds: _selectedSkillIds,
                    onSkillSelected: _onSkillSelected,
                  );
                }).toList(),
              );
            },
          ),

          const SizedBox(height: 32),
        ],
      ),
    );
  }
}
