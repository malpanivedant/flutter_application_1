class StringCalculator {
  static int add(String input) {
    if (input.isEmpty) return 0;

    input = input.replaceAll("\n", ",");
    final parts = input.split(",");
    return parts.fold(0, (sum, number) => sum + int.parse(number));
  }
}
