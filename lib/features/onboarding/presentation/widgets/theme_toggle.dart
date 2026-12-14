import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:evently_app/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class ThemeToggle extends StatelessWidget {
  const ThemeToggle({super.key});

  @override
  Widget build(BuildContext context) {
    bool isDark = false;
    return AnimatedToggleSwitch<bool>.rolling(
      current: isDark,
      values: const [false, true], // false = light, true = dark
      onChanged: (value) {
        isDark = value;
      },
      height: 36,
      indicatorSize: const Size.square(30),
      borderWidth: 3,
      style: ToggleStyle(
        backgroundColor: AppColors.primary,
        borderColor: AppColors.primary,
        indicatorColor: AppColors.white,
      ),
      customIconBuilder: (context, local, global) {
        final selected = local.value == global.current;
        return Icon(
          local.value ? Icons.nightlight_round : Icons.wb_sunny,
          size: 18,
          color: selected ? AppColors.primary : AppColors.white,
        );
      },
    );
  }
}
