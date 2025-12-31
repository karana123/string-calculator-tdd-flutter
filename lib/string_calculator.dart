//Commit 1 : Initial StringCalculator scaffold
// class StringCalculator {
//   int add(String numbers) {
//     return 0;
//   }
// }

//Commit 2 : empty string returns zero
// class StringCalculator {
//   int add(String numbers) {
//     if (numbers.isEmpty) {
//       return 0;
//     }
//     return 0;
//   }
// }

//Commit 3 : single number support

// int add(String numbers) {
//   if (numbers.isEmpty) return 0;

//   return int.parse(numbers);
// }

// Commit 4 : support comma separated numbers

// int add(String numbers) {
//   if (numbers.isEmpty) return 0;

//   final parts = numbers.split(',');
//   return parts.map(int.parse).reduce((a, b) => a + b);
// }

//Commit 5 : support unlimited numbers

// test('Multiple numbers return correct sum', () {
//   expect(calculator.add("1,2,3,4"), 10);
// });

//Commit 6 : support newline delimiter

// int add(String numbers) {
//   if (numbers.isEmpty) return 0;

//   final normalized = numbers.replaceAll('\n', ',');
//   final parts = normalized.split(',');

//   return parts.map(int.parse).reduce((a, b) => a + b);
// }

// Commit 7 : support Custom delimiter

// int add(String numbers) {
//   if (numbers.isEmpty) return 0;

//   String delimiter = ',';
//   String numberSection = numbers;

//   if (numbers.startsWith('//')) {
//     final parts = numbers.split('\n');
//     delimiter = parts[0].substring(2);
//     numberSection = parts[1];
//   }

//   numberSection = numberSection.replaceAll('\n', delimiter);
//   final values = numberSection.split(delimiter);

//   return values.map(int.parse).reduce((a, b) => a + b);
// }

// Commit 8 : Negative Number Exception

// int add(String numbers) {
//   if (numbers.isEmpty) return 0;

//   String delimiter = ',';
//   String numberSection = numbers;

//   if (numbers.startsWith('//')) {
//     final parts = numbers.split('\n');
//     delimiter = parts[0].substring(2);
//     numberSection = parts[1];
//   }

//   numberSection = numberSection.replaceAll('\n', delimiter);
//   final values = numberSection.split(delimiter).map(int.parse).toList();

//   final negatives = values.where((n) => n < 0).toList();
//   if (negatives.isNotEmpty) {
//     throw Exception(
//       "negative numbers not allowed ${negatives.join(',')}",
//     );
//   }

//   return values.reduce((a, b) => a + b);
// }

// The entire production logic will be as follows :

class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) return 0;

    String delimiter = ',';
    String numberSection = numbers;

    // Check for custom delimiter
    if (numbers.startsWith('//')) {
      final parts = numbers.split('\n');
      delimiter = parts[0].substring(2);
      numberSection = parts[1];
    }

    // Normalize new lines
    numberSection = numberSection.replaceAll('\n', delimiter);

    final values =
        numberSection.split(delimiter).map((e) => int.parse(e)).toList();

    // Check for negatives
    final negatives = values.where((n) => n < 0).toList();
    if (negatives.isNotEmpty) {
      throw Exception(
        'negative numbers not allowed ${negatives.join(',')}',
      );
    }

    return values.reduce((a, b) => a + b);
  }
}
