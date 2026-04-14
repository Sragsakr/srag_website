import 'package:http/http.dart' as http;
import 'dart:convert';

class FormService {
  static const String _formspreeEndpoint = 'https://formspree.io/f/xyzabcde';

  FormService._();

  static Future<FormSubmissionResult> submitContactForm({
    required String name,
    required String email,
    required String message,
    String? phone,
  }) async {
    try {
      final payload = {
        'name': name,
        'email': email,
        'message': message,
        if (phone != null && phone.isNotEmpty) 'phone': phone,
      };

      final response = await http.post(
        Uri.parse(_formspreeEndpoint),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode(payload),
      ).timeout(
        const Duration(seconds: 10),
        onTimeout: () {
          throw TimeoutException('Form submission timed out');
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return FormSubmissionResult.success(
          message: 'Thank you! Your message has been sent successfully.',
        );
      } else if (response.statusCode == 400) {
        return FormSubmissionResult.error(
          message: 'Invalid form data. Please check your input and try again.',
        );
      } else if (response.statusCode == 429) {
        return FormSubmissionResult.error(
          message: 'Too many submissions. Please try again later.',
        );
      } else {
        return FormSubmissionResult.error(
          message: 'Failed to submit form. Status: ${response.statusCode}',
        );
      }
    } on TimeoutException catch (_) {
      return FormSubmissionResult.error(
        message: 'Request timed out. Please check your connection and try again.',
      );
    } catch (e) {
      return FormSubmissionResult.error(
        message: 'An error occurred: ${e.toString()}',
      );
    }
  }
}

class FormSubmissionResult {
  final bool success;
  final String message;

  FormSubmissionResult({
    required this.success,
    required this.message,
  });

  factory FormSubmissionResult.success({required String message}) {
    return FormSubmissionResult(success: true, message: message);
  }

  factory FormSubmissionResult.error({required String message}) {
    return FormSubmissionResult(success: false, message: message);
  }
}

class TimeoutException implements Exception {
  final String message;

  TimeoutException(this.message);

  @override
  String toString() => message;
}
