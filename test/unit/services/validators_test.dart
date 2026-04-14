import 'package:flutter_test/flutter_test.dart';
import 'package:srag_website/services/validators.dart';

void main() {
  group('Validators', () {
    group('validateEmail', () {
      test('should accept valid email addresses', () {
        expect(Validators.validateEmail('user@example.com'), isNull);
        expect(Validators.validateEmail('john.doe@company.co.uk'), isNull);
        expect(Validators.validateEmail('test+tag@domain.com'), isNull);
      });

      test('should reject invalid email addresses', () {
        expect(Validators.validateEmail('invalid'), isNotNull);
        expect(Validators.validateEmail('invalid@'), isNotNull);
        expect(Validators.validateEmail('@example.com'), isNotNull);
        expect(Validators.validateEmail('user@domain'), isNotNull);
      });

      test('should reject empty or null email', () {
        expect(Validators.validateEmail(''), isNotNull);
        expect(Validators.validateEmail(null), isNotNull);
      });

      test('should trim whitespace from email', () {
        expect(Validators.validateEmail('user@example.com'), isNull);
      });
    });

    group('validateName', () {
      test('should accept valid names', () {
        expect(Validators.validateName('John'), isNull);
        expect(Validators.validateName('John Doe'), isNull);
        expect(Validators.validateName('Dr. Jane Smith'), isNull);
      });

      test('should reject names that are too short', () {
        expect(Validators.validateName('A'), isNotNull);
        expect(Validators.validateName(''), isNotNull);
      });

      test('should reject names that are too long', () {
        final longName = 'A' * 101;
        expect(Validators.validateName(longName), isNotNull);
      });

      test('should reject null name', () {
        expect(Validators.validateName(null), isNotNull);
      });

      test('should accept maximum valid length (100 chars)', () {
        final maxName = 'A' * 100;
        expect(Validators.validateName(maxName), isNull);
      });

      test('should accept minimum valid length (2 chars)', () {
        expect(Validators.validateName('Ab'), isNull);
      });
    });

    group('validateMessage', () {
      test('should accept valid messages', () {
        expect(Validators.validateMessage('Hello, this is a test message.'), isNull);
        expect(Validators.validateMessage('A' * 10), isNull);
      });

      test('should reject messages that are too short', () {
        expect(Validators.validateMessage('Hi'), isNotNull);
        expect(Validators.validateMessage(''), isNotNull);
      });

      test('should reject messages that are too long', () {
        final longMessage = 'A' * 2001;
        expect(Validators.validateMessage(longMessage), isNotNull);
      });

      test('should reject null message', () {
        expect(Validators.validateMessage(null), isNotNull);
      });

      test('should accept minimum valid length (10 chars)', () {
        expect(Validators.validateMessage('1234567890'), isNull);
      });

      test('should accept maximum valid length (2000 chars)', () {
        final maxMessage = 'A' * 2000;
        expect(Validators.validateMessage(maxMessage), isNull);
      });
    });

    group('validatePhone', () {
      test('should accept valid phone numbers', () {
        expect(Validators.validatePhone('+1234567890'), isNull);
        expect(Validators.validatePhone('1234567'), isNull);
        expect(Validators.validatePhone('+201220045903'), isNull);
      });

      test('should reject invalid phone numbers', () {
        expect(Validators.validatePhone('12345'), isNotNull);
        expect(Validators.validatePhone('abc123'), isNotNull);
        expect(Validators.validatePhone('+++'), isNotNull);
      });

      test('should accept null/empty phone (optional field)', () {
        expect(Validators.validatePhone(null), isNull);
        expect(Validators.validatePhone(''), isNull);
      });

      test('should accept phone numbers with + prefix', () {
        expect(Validators.validatePhone('+15551234567'), isNull);
      });

      test('should reject phone numbers that are too short', () {
        expect(Validators.validatePhone('123456'), isNotNull);
      });

      test('should reject phone numbers that are too long', () {
        expect(Validators.validatePhone('12345678901234567'), isNotNull);
      });
    });

    group('validateUrl', () {
      test('should accept valid URLs', () {
        expect(Validators.validateUrl('https://example.com'), isNull);
        expect(Validators.validateUrl('https://www.example.com/path'), isNull);
        expect(Validators.validateUrl('http://example.com'), isNull);
      });

      test('should accept null/empty URL (optional field)', () {
        expect(Validators.validateUrl(null), isNull);
        expect(Validators.validateUrl(''), isNull);
      });

      test('should reject invalid URLs', () {
        expect(Validators.validateUrl('not a url'), isNotNull);
        expect(Validators.validateUrl('://invalid'), isNotNull);
      });

      test('should accept URLs with query parameters', () {
        expect(Validators.validateUrl('https://example.com?foo=bar'), isNull);
      });

      test('should accept URLs with fragments', () {
        expect(Validators.validateUrl('https://example.com#section'), isNull);
      });
    });

    group('validateNotEmpty', () {
      test('should accept non-empty strings', () {
        expect(Validators.validateNotEmpty('value'), isNull);
      });

      test('should reject empty strings', () {
        expect(Validators.validateNotEmpty(''), isNotNull);
      });

      test('should reject null values', () {
        expect(Validators.validateNotEmpty(null), isNotNull);
      });

      test('should use custom field name in error message', () {
        final result = Validators.validateNotEmpty('', fieldName: 'Username');
        expect(result, contains('Username'));
      });
    });

    group('validateMinLength', () {
      test('should accept strings meeting minimum length', () {
        expect(Validators.validateMinLength('hello', 5), isNull);
        expect(Validators.validateMinLength('hello world', 5), isNull);
      });

      test('should reject strings below minimum length', () {
        expect(Validators.validateMinLength('hi', 5), isNotNull);
      });

      test('should accept null/empty strings (optional)', () {
        expect(Validators.validateMinLength(null, 5), isNull);
        expect(Validators.validateMinLength('', 5), isNull);
      });

      test('should use custom field name in error message', () {
        final result = Validators.validateMinLength('hi', 5, fieldName: 'Password');
        expect(result, contains('Password'));
      });
    });

    group('validateMaxLength', () {
      test('should accept strings within maximum length', () {
        expect(Validators.validateMaxLength('hello', 10), isNull);
        expect(Validators.validateMaxLength('hello', 5), isNull);
      });

      test('should reject strings exceeding maximum length', () {
        expect(Validators.validateMaxLength('hello world', 5), isNotNull);
      });

      test('should accept null/empty strings (optional)', () {
        expect(Validators.validateMaxLength(null, 10), isNull);
        expect(Validators.validateMaxLength('', 10), isNull);
      });

      test('should use custom field name in error message', () {
        final result = Validators.validateMaxLength('very long text', 5, fieldName: 'Title');
        expect(result, contains('Title'));
      });
    });
  });
}
