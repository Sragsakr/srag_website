import 'package:flutter/material.dart';
import '../models/project.dart';
import '../services/data_loader.dart';
import '../services/filter_service.dart';
import '../widgets/project_list.dart';
import '../widgets/project_sort.dart';

class PortfolioScreen extends StatefulWidget {
  const PortfolioScreen({super.key});

  @override
  State<PortfolioScreen> createState() => _PortfolioScreenState();
}

class _PortfolioScreenState extends State<PortfolioScreen> {
  late Future<List<Project>> _projectsFuture;
  List<Project> _allProjects = [];
  List<Project> _filteredProjects = [];
  String? _selectedCategory;
  SortOption _sortOption = SortOption.recent;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _projectsFuture = _loadProjects();
  }

  Future<List<Project>> _loadProjects() async {
    setState(() => _isLoading = true);
    try {
      final projects = await DataLoader().loadProjects();
      setState(() {
        _allProjects = projects;
        _applyFilters();
      });
      return projects;
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error loading projects: $e')),
        );
      }
      return [];
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _applyFilters() {
    _filteredProjects = _allProjects;

    // Apply category filter
    if (_selectedCategory != null && _selectedCategory!.isNotEmpty) {
      _filteredProjects = FilterService.filterProjectsByCategory(
        _filteredProjects,
        _selectedCategory,
      );
    }

    // Apply sorting
    _filteredProjects = FilterService.sortProjects(
      _filteredProjects,
      _sortOption,
    );
  }

  void _onCategoryChanged(String? category) {
    setState(() {
      _selectedCategory = category;
      _applyFilters();
    });
  }

  void _onSortChanged(SortOption sort) {
    setState(() {
      _sortOption = sort;
      _applyFilters();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;
    final categories = FilterService.getUniqueCategories(_allProjects);

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Padding(
            padding: EdgeInsets.all(isMobile ? 16 : 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Portfolio',
                  style: Theme.of(context).textTheme.displayMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  '${_allProjects.length} production applications',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.outline,
                  ),
                ),
              ],
            ),
          ),

          // Filters
          if (categories.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    FilterChip(
                      label: const Text('All'),
                      selected: _selectedCategory == null || _selectedCategory!.isEmpty,
                      onSelected: (_) => _onCategoryChanged(null),
                    ),
                    const SizedBox(width: 8),
                    ...categories.map((category) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FilterChip(
                        label: Text(category),
                        selected: _selectedCategory == category,
                        onSelected: (_) => _onCategoryChanged(category),
                      ),
                    )),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 16),

          // Sort dropdown
          ProjectSort(
            selectedSort: _sortOption,
            onSortChanged: _onSortChanged,
          ),
          const SizedBox(height: 16),

          // Projects list
          FutureBuilder<List<Project>>(
            future: _projectsFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return SizedBox(
                  height: 400,
                  child: ProjectList(
                    projects: _filteredProjects,
                    isLoading: true,
                  ),
                );
              }

              if (snapshot.hasError) {
                return SizedBox(
                  height: 400,
                  child: ProjectList(
                    projects: _filteredProjects,
                    error: snapshot.error.toString(),
                  ),
                );
              }

              return SizedBox(
                height: _filteredProjects.isEmpty ? 400 : null,
                child: ProjectList(
                  projects: _filteredProjects,
                  isLoading: _isLoading,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
