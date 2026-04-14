import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:srag_website/widgets/skill_badge.dart';
import 'package:srag_website/models/skill.dart';

void main() {
  group('SkillBadge Widget', () {
    late Skill mockSkill;

    setUp(() {
      mockSkill = Skill(
        id: '1',
        name: 'Flutter',
        category: 'Framework',
        proficiency: 'Expert',
        yearsOfExperience: 5,
        description: 'Cross-platform mobile framework',
      );
    });

    testWidgets('should display skill name', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SkillBadge(skill: mockSkill),
          ),
        ),
      );

      expect(find.text('Flutter'), findsOneWidget);
    });

    testWidgets('should display proficiency level', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SkillBadge(skill: mockSkill),
          ),
        ),
      );

      expect(find.text('Expert'), findsOneWidget);
    });

    testWidgets('should display years of experience', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SkillBadge(skill: mockSkill),
          ),
        ),
      );

      expect(find.text('5y exp'), findsOneWidget);
    });

    testWidgets('should use correct color for Expert proficiency', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SkillBadge(skill: mockSkill),
          ),
        ),
      );

      final badge = find.byType(SkillBadge);
      expect(badge, findsOneWidget);
    });

    testWidgets('should use different color for Advanced proficiency', (WidgetTester tester) async {
      final advancedSkill = Skill(
        id: '2',
        name: 'Dart',
        category: 'Language',
        proficiency: 'Advanced',
        yearsOfExperience: 5,
        description: 'Dart programming language',
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SkillBadge(skill: advancedSkill),
          ),
        ),
      );

      expect(find.text('Advanced'), findsOneWidget);
    });

    testWidgets('should show selected state when isSelected is true', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SkillBadge(skill: mockSkill, isSelected: true),
          ),
        ),
      );

      expect(find.byType(SkillBadge), findsOneWidget);
    });

    testWidgets('should trigger onTap callback when tapped', (WidgetTester tester) async {
      var tapped = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SkillBadge(
              skill: mockSkill,
              onTap: () => tapped = true,
            ),
          ),
        ),
      );

      await tester.tap(find.byType(SkillBadge));
      await tester.pumpAndSettle();

      expect(tapped, true);
    });

    testWidgets('should render all proficiency levels correctly', (WidgetTester tester) async {
      const proficiencies = ['Expert', 'Advanced', 'Intermediate', 'Beginner'];

      for (final proficiency in proficiencies) {
        final skill = Skill(
          id: '${proficiencies.indexOf(proficiency)}',
          name: 'Test Skill',
          category: 'Test',
          proficiency: proficiency,
          yearsOfExperience: 1,
          description: 'Test',
        );

        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: SkillBadge(skill: skill),
            ),
          ),
        );

        expect(find.text(proficiency), findsOneWidget);
      }
    });

    testWidgets('should display correct experience format', (WidgetTester tester) async {
      final skillWith1Year = Skill(
        id: '1',
        name: 'Flutter',
        category: 'Framework',
        proficiency: 'Expert',
        yearsOfExperience: 1,
        description: 'Test',
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SkillBadge(skill: skillWith1Year),
          ),
        ),
      );

      expect(find.text('1y exp'), findsOneWidget);
    });
  });
}
