import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'core/app_colors.dart';
import 'core/app_strings.dart';
import 'presentation/provider/converter_provider.dart';
import 'presentation/screen/converter_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ConverterProvider(),
      child: const UnitConverterApp(),
    ),
  );
}

class UnitConverterApp extends StatelessWidget {
  const UnitConverterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.appTitle,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
        textTheme: GoogleFonts.interTextTheme(),
      ),
      home: const ConverterScreen(),
    );
  }
}
