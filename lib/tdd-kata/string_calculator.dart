class StringCalculator {
  static int add(String input) {
    if (input.isEmpty) return 0;

    String numbers = input;
    String delimiter = ",";

    if (input.startsWith("//")) {
      final split = input.split("\n");
      delimiter = split[0].substring(2);
      numbers = split[1];
    }

    numbers = numbers.replaceAll("\n", delimiter);

    final parts = numbers.split(delimiter).map(int.parse).toList();

    final negatives = parts.where((n) => n < 0).toList();
    if (negatives.isNotEmpty) {
      throw Exception("negatives not allowed: ${negatives.join(" ")}");
    }

    return (delimiter == '*')
        ? parts.fold(1, (sum, n) => sum * n)
        : parts.fold(0, (sum, n) => sum + n);
  }
}
