import 'package:flutter_application_1/tdd-kata/string_calculator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test("Test 1: returns 0 for empty string", () {
    expect(StringCalculator.add(""), 0);
  });

  test("Test 2: handle number as string", () {
    expect(StringCalculator.add("1"), 1);
  });

  test("Test 3: sum for comma separated numbers", () {
    expect(StringCalculator.add("1,5"), 6);
  });

  test("Test 4: sum for any amount of numbers", () {
    expect(StringCalculator.add("1,5,8"), 14);
  });

  test("Test 5: handle newlines between numbers", () {
    expect(StringCalculator.add("1\n2,3"), 6);
  });

  test("Test 6: support custom delimiter", () {
    expect(StringCalculator.add("//;\n1;2"), 3);
  });

  test("Test 7: throw exception on a negative number", () {
    expect(
      () => StringCalculator.add("1,-2,3"),
      throwsA(predicate(
          (e) => e.toString() == "Exception: negatives not allowed: -2")),
    );
  });

  test("Test 8: throw exception on multiple negative numbers", () {
    expect(
      () => StringCalculator.add("1,-2,3,-4"),
      throwsA(predicate(
          (e) => e.toString() == "Exception: negatives not allowed: -2 -4")),
    );
  });

  test('Test 9:  multiplying number if * is delimiter', () {
    expect(StringCalculator.add("//*\n2*3"), 6);
  });
}
