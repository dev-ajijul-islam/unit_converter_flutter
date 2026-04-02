import '../../domain/entities/unit_category.dart';

class UnitCategoryModel extends UnitCategory {
  final Map<String, double>? rates;

  UnitCategoryModel({
    required super.name,
    required super.units,
    this.rates,
  });

  @override
  double convert(double value, String from, String to) {
    if (from == to) return value;

    if (name == 'Temperature') {
      return _convertTemperature(value, from, to);
    }

    if (rates == null) return 0.0;

    final fromRate = rates![from] ?? 1.0;
    final toRate = rates![to] ?? 1.0;

    // Convert to base unit then to target
    return (value * fromRate) / toRate;
  }

  double _convertTemperature(double value, String from, String to) {
    double celsius;

    // To Celsius first
    switch (from) {
      case 'Celsius':
        celsius = value;
        break;
      case 'Fahrenheit':
        celsius = (value - 32) * 5 / 9;
        break;
      case 'Kelvin':
        celsius = value - 273.15;
        break;
      default:
        celsius = value;
    }

    // To Target
    switch (to) {
      case 'Celsius':
        return celsius;
      case 'Fahrenheit':
        return (celsius * 9 / 5) + 32;
      case 'Kelvin':
        return celsius + 273.15;
      default:
        return celsius;
    }
  }

  // Predefined models
  static List<UnitCategoryModel> get defaultCategories => [
        UnitCategoryModel(
          name: 'Length',
          units: ['Meter', 'Kilometer', 'Centimeter', 'Millimeter'],
          rates: {
            'Meter': 1.0,
            'Kilometer': 1000.0,
            'Centimeter': 0.01,
            'Millimeter': 0.001,
          },
        ),
        UnitCategoryModel(
          name: 'Weight',
          units: ['Gram', 'Kilogram', 'Pound'],
          rates: {
            'Gram': 1.0,
            'Kilogram': 1000.0,
            'Pound': 453.592,
          },
        ),
        UnitCategoryModel(
          name: 'Temperature',
          units: ['Celsius', 'Fahrenheit', 'Kelvin'],
        ),
      ];
}
