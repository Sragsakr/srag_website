import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class RateLimitService {
  static const String _storageKey = 'contact_form_submissions';
  static const int _maxSubmissions = 5;
  static const Duration _timeWindow = Duration(hours: 24);

  RateLimitService._();

  static Future<RateLimitResult> checkRateLimit() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final submissionsJson = prefs.getString(_storageKey);

      final now = DateTime.now();
      final submissions = <DateTime>[];

      if (submissionsJson != null) {
        try {
          final decoded = jsonDecode(submissionsJson) as List;
          for (final timestamp in decoded) {
            final submissionTime = DateTime.parse(timestamp as String);
            // Keep only submissions within the time window
            if (now.difference(submissionTime).inHours < 24) {
              submissions.add(submissionTime);
            }
          }
        } catch (e) {
          // If storage is corrupted, start fresh
          submissions.clear();
        }
      }

      // Check if limit exceeded
      if (submissions.length >= _maxSubmissions) {
        final oldestSubmission = submissions.reduce(
          (a, b) => a.isBefore(b) ? a : b,
        );
        final resetTime = oldestSubmission.add(_timeWindow);
        final waitTime = resetTime.difference(now);

        return RateLimitResult(
          allowed: false,
          remaining: 0,
          resetTime: resetTime,
          message:
              'Too many submissions. Please try again in ${_formatDuration(waitTime)}.',
        );
      }

      return RateLimitResult(
        allowed: true,
        remaining: _maxSubmissions - submissions.length,
        resetTime: null,
        message: null,
      );
    } catch (e) {
      // On error, allow submission but log
      return RateLimitResult(
        allowed: true,
        remaining: _maxSubmissions,
        resetTime: null,
        message: null,
      );
    }
  }

  static Future<void> recordSubmission() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final submissionsJson = prefs.getString(_storageKey);

      final submissions = <DateTime>[];
      final now = DateTime.now();

      if (submissionsJson != null) {
        try {
          final decoded = jsonDecode(submissionsJson) as List;
          for (final timestamp in decoded) {
            final submissionTime = DateTime.parse(timestamp as String);
            // Keep only submissions within the time window
            if (now.difference(submissionTime).inHours < 24) {
              submissions.add(submissionTime);
            }
          }
        } catch (e) {
          // If storage is corrupted, start fresh
          submissions.clear();
        }
      }

      // Add current submission
      submissions.add(now);

      // Store updated list
      final encoded = jsonEncode(
        submissions.map((dt) => dt.toIso8601String()).toList(),
      );
      await prefs.setString(_storageKey, encoded);
    } catch (e) {
      // Silently fail if storage error
    }
  }

  static Future<void> clearSubmissionHistory() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_storageKey);
    } catch (e) {
      // Silently fail
    }
  }

  static String _formatDuration(Duration duration) {
    if (duration.inHours > 0) {
      final hours = duration.inHours;
      final minutes = duration.inMinutes % 60;
      if (minutes > 0) {
        return '$hours hour${hours > 1 ? 's' : ''} and $minutes minute${minutes > 1 ? 's' : ''}';
      }
      return '$hours hour${hours > 1 ? 's' : ''}';
    } else if (duration.inMinutes > 0) {
      final minutes = duration.inMinutes;
      return '$minutes minute${minutes > 1 ? 's' : ''}';
    } else {
      return 'a few seconds';
    }
  }
}

class RateLimitResult {
  final bool allowed;
  final int remaining;
  final DateTime? resetTime;
  final String? message;

  RateLimitResult({
    required this.allowed,
    required this.remaining,
    required this.resetTime,
    required this.message,
  });
}
