import 'package:bookia/core/utils/app_validator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AppValidator', () {
    test('isEmailValid', () {
      expect(AppValidator.isEmailValid('user@mail.com'), isTrue);
      expect(AppValidator.isEmailValid('user@mail'), isFalse);
    });

    test('phone', () {
      expect(AppValidator.phone('01012345678'), isNull);
      expect(AppValidator.phone('0101234'), isNotNull);
    });
  });
}
