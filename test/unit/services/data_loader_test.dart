import 'package:flutter_test/flutter_test.dart';
import 'package:srag_website/services/data_loader.dart';
import 'package:srag_website/models/project.dart';
import 'package:srag_website/models/skill.dart';
import 'package:srag_website/models/profile.dart';

void main() {
  group('DataLoader', () {
    late DataLoader dataLoader;

    setUp(() {
      dataLoader = DataLoader();
    });

    group('loadProjects', () {
      test('should load projects from JSON data', () async {
        final projects = await dataLoader.loadProjects();

        expect(projects, isNotEmpty);
        expect(projects, isA<List<Project>>());
        expect(projects.length, greaterThan(0));
      });

      test('should load projects with all required fields', () async {
        final projects = await dataLoader.loadProjects();
        final project = projects.first;

        expect(project.id, isNotNull);
        expect(project.name, isNotEmpty);
        expect(project.category, isNotEmpty);
        expect(project.description, isNotEmpty);
        expect(project.platforms, isNotEmpty);
        expect(project.storeLinks, isNotNull);
        expect(project.launchDate, isNotNull);
        expect(project.skills, isNotEmpty);
        expect(project.status, isNotEmpty);
      });

      test('should cache projects after first load', () async {
        final projects1 = await dataLoader.loadProjects();
        final projects2 = await dataLoader.loadProjects();

        expect(projects1, equals(projects2));
      });

      test('should have valid launch dates', () async {
        final projects = await dataLoader.loadProjects();

        for (final project in projects) {
          expect(project.launchDate.isBefore(DateTime.now()), true);
        }
      });

      test('should have at least one featured project', () async {
        final projects = await dataLoader.loadProjects();
        final featured = projects.where((p) => p.featured).toList();

        expect(featured, isNotEmpty);
      });
    });

    group('loadSkills', () {
      test('should load skills from JSON data', () async {
        final skills = await dataLoader.loadSkills();

        expect(skills, isNotEmpty);
        expect(skills, isA<List<Skill>>());
        expect(skills.length, greaterThan(0));
      });

      test('should load skills with all required fields', () async {
        final skills = await dataLoader.loadSkills();
        final skill = skills.first;

        expect(skill.id, isNotNull);
        expect(skill.name, isNotEmpty);
        expect(skill.category, isNotEmpty);
        expect(skill.proficiency, isNotEmpty);
        expect(skill.yearsOfExperience, greaterThan(0));
      });

      test('should have valid proficiency levels', () async {
        final skills = await dataLoader.loadSkills();
        const validProficiencies = ['Expert', 'Advanced', 'Intermediate', 'Beginner'];

        for (final skill in skills) {
          expect(validProficiencies.contains(skill.proficiency), true);
        }
      });

      test('should group skills by category', () async {
        final skills = await dataLoader.loadSkills();
        final categories = skills.map((s) => s.category).toSet();

        expect(categories, isNotEmpty);
        expect(categories.length, greaterThan(1));
      });

      test('should cache skills after first load', () async {
        final skills1 = await dataLoader.loadSkills();
        final skills2 = await dataLoader.loadSkills();

        expect(skills1, equals(skills2));
      });
    });

    group('loadProfile', () {
      test('should load profile from JSON data', () async {
        final profile = await dataLoader.loadProfile();

        expect(profile, isNotNull);
        expect(profile, isA<Profile>());
      });

      test('should load profile with all required fields', () async {
        final profile = await dataLoader.loadProfile();

        expect(profile.name, isNotEmpty);
        expect(profile.title, isNotEmpty);
        expect(profile.email, isNotEmpty);
        expect(profile.phone, isNotEmpty);
        expect(profile.location, isNotEmpty);
        expect(profile.bio, isNotEmpty);
        expect(profile.yearsOfExperience, greaterThan(0));
        expect(profile.links, isNotNull);
      });

      test('should have valid email format', () async {
        final profile = await dataLoader.loadProfile();
        final emailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');

        expect(emailRegex.hasMatch(profile.email), true);
      });

      test('should have social links', () async {
        final profile = await dataLoader.loadProfile();

        expect(profile.links.linkedin, isNotNull);
      });

      test('should cache profile after first load', () async {
        final profile1 = await dataLoader.loadProfile();
        final profile2 = await dataLoader.loadProfile();

        expect(profile1.name, equals(profile2.name));
        expect(profile1.email, equals(profile2.email));
      });
    });

    group('Data consistency', () {
      test('project skills should exist in skills list', () async {
        final projects = await dataLoader.loadProjects();
        final skills = await dataLoader.loadSkills();
        final skillNames = skills.map((s) => s.name.toLowerCase()).toSet();

        for (final project in projects) {
          for (final skillName in project.skills) {
            expect(
              skillNames.contains(skillName.toLowerCase()),
              true,
              reason: 'Project skill "$skillName" from ${project.name} not found in skills list',
            );
          }
        }
      });

      test('should have reasonable years of experience across skills', () async {
        final skills = await dataLoader.loadSkills();

        for (final skill in skills) {
          expect(skill.yearsOfExperience, greaterThan(0));
          expect(skill.yearsOfExperience, lessThanOrEqualTo(20));
        }
      });
    });
  });
}
