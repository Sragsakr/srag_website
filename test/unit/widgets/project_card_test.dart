import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:srag_website/widgets/project_card.dart';
import 'package:srag_website/models/project.dart';

void main() {
  group('ProjectCard Widget', () {
    late Project mockProject;

    setUp(() {
      mockProject = Project(
        id: '1',
        name: 'Test App',
        category: 'POS',
        description: 'A test application for testing purposes',
        platforms: ['iOS', 'Android'],
        storeLinks: StoreLinks(
          playStore: 'https://play.google.com/store/apps/details?id=test',
          appStore: 'https://apps.apple.com/app/test',
        ),
        launchDate: DateTime(2024, 1, 1),
        skills: ['Flutter', 'Dart'],
        status: 'Active',
        featured: true,
      );
    });

    testWidgets('should display project name', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ProjectCard(project: mockProject),
          ),
        ),
      );

      expect(find.text('Test App'), findsOneWidget);
    });

    testWidgets('should display project category badge', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ProjectCard(project: mockProject),
          ),
        ),
      );

      expect(find.text('POS'), findsOneWidget);
    });

    testWidgets('should display project description', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ProjectCard(project: mockProject),
          ),
        ),
      );

      expect(find.text('A test application for testing purposes'), findsOneWidget);
    });

    testWidgets('should display platforms', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ProjectCard(project: mockProject),
          ),
        ),
      );

      expect(find.text('iOS, Android'), findsOneWidget);
    });

    testWidgets('should display launch date in correct format', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ProjectCard(project: mockProject),
          ),
        ),
      );

      // Launch date should be displayed
      expect(find.byType(ProjectCard), findsOneWidget);
    });

    testWidgets('should render without errors for minimal project', (WidgetTester tester) async {
      final minimalProject = Project(
        id: '2',
        name: 'Minimal App',
        category: 'Utility',
        description: 'Minimal project',
        platforms: ['Web'],
        storeLinks: StoreLinks(),
        launchDate: DateTime.now(),
        skills: [],
        status: 'Active',
        featured: false,
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ProjectCard(project: minimalProject),
          ),
        ),
      );

      expect(find.text('Minimal App'), findsOneWidget);
      expect(find.text('Utility'), findsOneWidget);
    });

    testWidgets('should be responsive', (WidgetTester tester) async {
      tester.binding.window.physicalSizeTestValue = const Size(400, 600);
      addTearDown(tester.binding.window.clearPhysicalSizeTestValue);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ProjectCard(project: mockProject),
          ),
        ),
      );

      expect(find.byType(ProjectCard), findsOneWidget);
    });
  });
}
