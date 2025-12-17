import 'package:flutter_application_1/tdd-kata/string_calculator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test("Test 1: returns 0 for empty string", () {
    expect(StringCalculator.add(""), 0);
  });
}
