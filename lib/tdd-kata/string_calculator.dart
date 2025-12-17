class StringCalculator {
  static int add(String input) {
    if (input.isEmpty) return 0;

    String numbers = input;
    String delimiter = ",";

    // Custom delimiter syntax
    if (input.startsWith("//")) {
      final split = input.split("\n");
      delimiter = split[0].substring(2);
      numbers = split[1];
    }

    // Normalize newlines
    numbers = numbers.replaceAll("\n", delimiter);

    final parts = numbers.split(delimiter).map(int.parse).toList();

    // SINGLE NEGATIVE handling
    for (final n in parts) {
      if (n < 0) {
        throw Exception("negatives not allowed: $n");
      }
    }

    return parts.fold(0, (sum, n) => sum + n);
  }
}
