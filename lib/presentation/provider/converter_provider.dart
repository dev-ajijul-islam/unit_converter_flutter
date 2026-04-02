import 'package:flutter/material.dart';
import '../../data/models/unit_category_model.dart';

class ConverterProvider extends ChangeNotifier {
  final List<UnitCategoryModel> categories = UnitCategoryModel.defaultCategories;
  
  late UnitCategoryModel _selectedCategory;
  late String _fromUnit;
  late String _toUnit;
  String _inputValue = '';
  
  ConverterProvider() {
    _selectedCategory = categories.first;
    _fromUnit = _selectedCategory.units.first;
    _toUnit = _selectedCategory.units[1];
  }

  UnitCategoryModel get selectedCategory => _selectedCategory;
  String get fromUnit => _fromUnit;
  String get toUnit => _toUnit;
  String get inputValue => _inputValue;

  void setCategory(UnitCategoryModel category) {
    if (_selectedCategory == category) return;
    _selectedCategory = category;
    _fromUnit = category.units.first;
    _toUnit = category.units.length > 1 ? category.units[1] : category.units.first;
    notifyListeners();
  }

  void setFromUnit(String unit) {
    if (_fromUnit == unit) return;
    _fromUnit = unit;
    notifyListeners();
  }

  void setToUnit(String unit) {
    if (_toUnit == unit) return;
    _toUnit = unit;
    notifyListeners();
  }

  void setInputValue(String value) {
    if (_inputValue == value) return;
    _inputValue = value;
    notifyListeners();
  }

  void swapUnits() {
    final temp = _fromUnit;
    _fromUnit = _toUnit;
    _toUnit = temp;
    notifyListeners();
  }

  double? get result {
    if (_inputValue.isEmpty) return null;
    try {
      final val = double.parse(_inputValue.replaceAll(',', '.'));
      return _selectedCategory.convert(val, _fromUnit, _toUnit);
    } catch (_) {
      return null;
    }
  }

  // Icon mapping (Presentation layer responsibility)
  IconData getIconForCategory(String categoryName) {
    switch (categoryName) {
      case 'Length':
        return Icons.straighten;
      case 'Weight':
        return Icons.fitness_center;
      case 'Temperature':
        return Icons.thermostat;
      default:
        return Icons.category;
    }
  }
}
