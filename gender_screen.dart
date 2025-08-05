import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/widgets/input_screen.dart';
import '../../core/colors_manager.dart';
import '../../core/style_manager.dart';

class GenderScreen extends StatefulWidget {
  const GenderScreen({super.key});

  @override
  State<GenderScreen> createState() => _GenderScreenState();
}

class _GenderScreenState extends State<GenderScreen> {
  String? selectedGender; // 👈 بدل enum خليتها String

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.background,
      appBar: AppBar(
        backgroundColor: ColorManager.background,
        title: Text("BMI Calculator", style: StyleManager.title),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: Row(
              children: [
                GenderSelection(
                  title: "Male",
                  icon: Icons.male,
                  isSelected: selectedGender == "Male",
                  ontap: () {
                    setState(() => selectedGender = "Male");
                  },
                ),
                GenderSelection(
                  title: "Female",
                  icon: Icons.female,
                  isSelected: selectedGender == "Female",
                  ontap: () {
                    setState(() => selectedGender = "Female");
                  },
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () {
              if (selectedGender != null) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => InputScreen(
                      gender: selectedGender!, // 👈 نبعت الـ String
                    ),
                  ),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Please select gender")),
                );
              }
            },
            child: Container(
              height: 60,
              width: double.infinity,
              color: ColorManager.pink,
              child: Center(child: Text("Next", style: StyleManager.title)),
            ),
          ),
        ],
      ),
    );
  }
}

class GenderSelection extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback ontap;
  final bool isSelected;

  const GenderSelection({
    super.key,
    required this.title,
    required this.icon,
    required this.ontap,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: ontap,
        child: Container(
          margin: const EdgeInsets.all(10.0),
          padding: const EdgeInsets.all(10.0),
          decoration: BoxDecoration(
            color: isSelected
                ? ColorManager.pink
                : ColorManager.cardColor, // 👈 اللون الأساسي Gray، المختار Pink
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 80, color: ColorManager.white),
              const SizedBox(height: 10),
              Text(title, style: StyleManager.label),
            ],
          ),
        ),
      ),
    );
  }
}
