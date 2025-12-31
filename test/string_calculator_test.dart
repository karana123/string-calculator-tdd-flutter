import 'package:flutter_test/flutter_test.dart';
import 'package:string_calculator/string_calculator.dart';

void main() {
  late StringCalculator calculator;

  setUp(() {
    calculator = StringCalculator();
  });

  test('Empty string returns 0', () {
    expect(calculator.add(""), 0);
  });

  test('Single number returns the number itself', () {
    expect(calculator.add("1"), 1);
  });

  test('Two numbers separated by comma return sum', () {
    expect(calculator.add("1,5"), 6);
  });

  test('Multiple numbers return correct sum', () {
    expect(calculator.add("1,2,3,4"), 10);
  });

  test('New lines between numbers are supported', () {
    expect(calculator.add("1\n2,3"), 6);
  });

  test('Custom delimiter is supported', () {
    expect(calculator.add("//;\n1;2"), 3);
  });

  test(
    'Negative numbers throw exception with all negatives',
    () {
      expect(
        () => calculator.add("1,-2,3,-4"),
        throwsA(
          predicate(
            (e) =>
                e is Exception &&
                e.toString().contains(
                      "negative numbers not allowed -2,-4",
                    ),
          ),
        ),
      );
    },
  );
}
