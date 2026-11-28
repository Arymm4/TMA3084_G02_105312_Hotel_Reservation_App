import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_reservation_app/validators.dart';

void main() {
  group('validateName', () {
    test('rejects null', () {
      expect(validateName(null), 'Please enter your name');
    });

    test('rejects empty or blank names', () {
      expect(validateName(''), 'Please enter your name');
      expect(validateName('   '), 'Please enter your name');
    });

    test('rejects short names', () {
      expect(validateName('Al'), 'Name must have at least 3 characters');
    });

    test('accepts valid names', () {
      expect(validateName('Ali'), isNull);
      expect(validateName('  Siti Aminah  '), isNull);
    });
  });

  group('validateEmail', () {
    test('rejects empty emails', () {
      expect(validateEmail(null), 'Please enter your email');
      expect(validateEmail(''), 'Please enter your email');
    });

    test('rejects invalid emails', () {
      expect(validateEmail('ali@'), 'Enter a valid email address');
    });

    test('accepts valid emails', () {
      expect(validateEmail('ali@mail.com'), isNull);
    });
  });

  group('validatePhone', () {
    test('rejects empty phone numbers', () {
      expect(validatePhone(null), 'Please enter your phone number');
      expect(validatePhone(''), 'Please enter your phone number');
    });

    test('rejects short phone numbers', () {
      expect(validatePhone('12345'), 'Use 10 or 11 digits, numbers only');
    });

    test('rejects non-numeric phone numbers', () {
      expect(validatePhone('01234abcde'), 'Use 10 or 11 digits, numbers only');
    });

    test('accepts 10 or 11 digits', () {
      expect(validatePhone('0123456789'), isNull);
      expect(validatePhone('01123456789'), isNull);
    });
  });

  group('validateCheckIn', () {
    test('rejects missing date', () {
      expect(validateCheckIn(null), 'Choose a check-in date');
    });

    test('accepts selected date', () {
      expect(validateCheckIn(DateTime.now()), isNull);
    });
  });

  group('validateAgreement', () {
    test('rejects unchecked policy', () {
      expect(validateAgreement(false), 'Please accept the hotel policy');
    });

    test('accepts checked policy', () {
      expect(validateAgreement(true), isNull);
    });
  });
}
