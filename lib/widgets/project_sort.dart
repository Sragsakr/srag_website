import 'package:flutter/material.dart';
import '../services/filter_service.dart';

class ProjectSort extends StatelessWidget {
  final SortOption selectedSort;
  final ValueChanged<SortOption> onSortChanged;

  const ProjectSort({
    super.key,
    required this.selectedSort,
    required this.onSortChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Text(
            'Sort by:',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: DropdownButton<SortOption>(
              value: selectedSort,
              onChanged: (newSort) {
                if (newSort != null) {
                  onSortChanged(newSort);
                }
              },
              items: SortOption.values
                  .map((sort) => DropdownMenuItem(
                        value: sort,
                        child: Text(sort.label),
                      ))
                  .toList(),
              isExpanded: true,
              underline: Container(),
            ),
          ),
        ],
      ),
    );
  }
}
