import 'package:flutter/material.dart';
import '../../core/colors_manager.dart';
import '../../core/style_manager.dart';

class InputScreen extends StatefulWidget {
  final String gender;
  const InputScreen({super.key, required this.gender});

  @override
  State<InputScreen> createState() => _InputScreenState();
}

class _InputScreenState extends State<InputScreen> {
  int height = 160;
  int weight = 60;
  int age = 25;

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
            child: Card(
              color: ColorManager.cardColor,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Height", style: StyleManager.label),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(height.toString(), style: StyleManager.number),
                      Text("cm", style: StyleManager.label),
                    ],
                  ),
                  Slider(
                    value: height.toDouble(),
                    min: 100,
                    max: 220,
                    activeColor: ColorManager.pink,
                    onChanged: (val) {
                      setState(() {
                        height = val.toInt();
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Row(
              children: [
                _buildCounterCard("Weight", weight, (v) {
                  setState(() => weight += v);
                }),
                _buildCounterCard("Age", age, (v) {
                  setState(() => age += v);
                }),
              ],
            ),
          ),
          Container(
            color: ColorManager.pink,
            width: double.infinity,
            height: 60,
            child: Center(child: Text("Calculate", style: StyleManager.title)),
          ),
        ],
      ),
    );
  }

  Widget _buildCounterCard(String label, int value, Function(int) onChange) {
    return Expanded(
      child: Card(
        color: ColorManager.cardColor,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(label, style: StyleManager.label),
            Text(value.toString(), style: StyleManager.number),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () => onChange(-1),
                  icon: Icon(Icons.remove, color: ColorManager.white),
                ),
                IconButton(
                  onPressed: () => onChange(1),
                  icon: Icon(Icons.add, color: ColorManager.white),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
