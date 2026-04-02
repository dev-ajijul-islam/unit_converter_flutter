import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/app_colors.dart';
import '../../core/app_strings.dart';
import '../provider/converter_provider.dart';
import '../widget/category_selector.dart';
import '../widget/input_field.dart';
import '../widget/result_card.dart';
import '../widget/unit_drop_down.dart';

class ConverterScreen extends StatelessWidget {
  const ConverterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          AppStrings.appTitle,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.white,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {},
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF4C87FE), Color(0xFF2665F1)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CategorySelector(),
            const SizedBox(height: 24),
            const InputField(),
            const SizedBox(height: 20),
            const Divider(color: AppColors.border, height: 1),
            const SizedBox(height: 20),
            Consumer<ConverterProvider>(
              builder: (context, provider, child) {
                return Stack(
                  alignment: Alignment.center,
                  children: [
                    Column(
                      children: [
                        UnitDropDown(
                          label: AppStrings.from,
                          value: provider.fromUnit,
                          items: provider.selectedCategory.units,
                          onChanged: (val) => provider.setFromUnit(val!),
                        ),
                        const SizedBox(height: 20),
                        const Divider(color: AppColors.border, height: 1, indent: 40, endIndent: 40),
                        const SizedBox(height: 20),
                        UnitDropDown(
                          label: AppStrings.to,
                          value: provider.toUnit,
                          items: provider.selectedCategory.units,
                          onChanged: (val) => provider.setToUnit(val!),
                        ),
                      ],
                    ),
                    GestureDetector(
                      onTap: provider.swapUnits,
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primary.withAlpha(60),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                          border: Border.all(color: AppColors.background, width: 4),
                        ),
                        child: const Icon(
                          Icons.swap_horiz,
                          color: Colors.white,
                          size: 26,
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 20),
            const ResultCard(),
          ],
        ),
      ),
    );
  }
}
