abstract class UnitCategory {
  final String name;
  final List<String> units;

  const UnitCategory({
    required this.name,
    required this.units,
  });

  double convert(double value, String from, String to);
}
