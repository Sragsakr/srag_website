import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/project.dart';
import '../models/skill.dart';
import '../models/experience.dart';
import '../models/achievement.dart';
import '../models/profile.dart';

class DataLoader {
  static final DataLoader _instance = DataLoader._internal();

  // Cache loaded data
  List<Project>? _cachedProjects;
  List<Skill>? _cachedSkills;
  List<Experience>? _cachedExperience;
  List<Achievement>? _cachedAchievements;
  Profile? _cachedProfile;

  DataLoader._internal();

  factory DataLoader() {
    return _instance;
  }

  Future<List<Project>> loadProjects() async {
    if (_cachedProjects != null) {
      return _cachedProjects!;
    }

    try {
      final String jsonString = await rootBundle.loadString('lib/data/projects.json');
      final List<dynamic> jsonData = jsonDecode(jsonString);
      _cachedProjects = jsonData.map((json) => Project.fromJson(json as Map<String, dynamic>)).toList();
      return _cachedProjects!;
    } catch (e) {
      throw Exception('Failed to load projects: $e');
    }
  }

  Future<List<Skill>> loadSkills() async {
    if (_cachedSkills != null) {
      return _cachedSkills!;
    }

    try {
      final String jsonString = await rootBundle.loadString('lib/data/skills.json');
      final List<dynamic> jsonData = jsonDecode(jsonString);
      _cachedSkills = jsonData.map((json) => Skill.fromJson(json as Map<String, dynamic>)).toList();
      return _cachedSkills!;
    } catch (e) {
      throw Exception('Failed to load skills: $e');
    }
  }

  Future<List<Experience>> loadExperience() async {
    if (_cachedExperience != null) {
      return _cachedExperience!;
    }

    try {
      final String jsonString = await rootBundle.loadString('lib/data/experience.json');
      final List<dynamic> jsonData = jsonDecode(jsonString);
      _cachedExperience = jsonData.map((json) => Experience.fromJson(json as Map<String, dynamic>)).toList();
      return _cachedExperience!;
    } catch (e) {
      throw Exception('Failed to load experience: $e');
    }
  }

  Future<List<Achievement>> loadAchievements() async {
    if (_cachedAchievements != null) {
      return _cachedAchievements!;
    }

    try {
      final String jsonString = await rootBundle.loadString('lib/data/achievements.json');
      final List<dynamic> jsonData = jsonDecode(jsonString);
      _cachedAchievements = jsonData.map((json) => Achievement.fromJson(json as Map<String, dynamic>)).toList();
      return _cachedAchievements!;
    } catch (e) {
      throw Exception('Failed to load achievements: $e');
    }
  }

  Future<Profile> loadProfile() async {
    if (_cachedProfile != null) {
      return _cachedProfile!;
    }

    try {
      final String jsonString = await rootBundle.loadString('lib/data/profile.json');
      final Map<String, dynamic> jsonData = jsonDecode(jsonString);
      _cachedProfile = Profile.fromJson(jsonData);
      return _cachedProfile!;
    } catch (e) {
      throw Exception('Failed to load profile: $e');
    }
  }

  void clearCache() {
    _cachedProjects = null;
    _cachedSkills = null;
    _cachedExperience = null;
    _cachedAchievements = null;
    _cachedProfile = null;
  }
}
