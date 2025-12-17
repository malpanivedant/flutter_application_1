class StringCalculator {
  static int add(String input) {
    if (input.isEmpty) return 0;

    if (input.contains(",")) {
      final parts = input.split(",");
      return int.parse(parts[0]) + int.parse(parts[1]);
    }

    return int.parse(input);
  }
}
