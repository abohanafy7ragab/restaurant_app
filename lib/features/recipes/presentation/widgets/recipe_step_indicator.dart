import 'package:flutter/material.dart';

class RecipeStepIndicator extends StatelessWidget {
  const RecipeStepIndicator({required this.step, super.key});
  final int step;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(18),
    child: Row(
      children: List.generate(5, (index) {
        final active = index <= step;
        final color = step == 4 ? Colors.green : const Color(0xffff9900);
        return Expanded(
          child: Row(
            children: [
              CircleAvatar(
                radius: 10,
                backgroundColor: active ? color : Colors.grey.shade300,
                child: Text(
                  '${index + 1}',
                  style: const TextStyle(fontSize: 9, color: Colors.white),
                ),
              ),
              if (index < 4)
                Expanded(
                  child: Container(
                    height: 2,
                    color: index < step ? color : Colors.grey.shade300,
                  ),
                ),
            ],
          ),
        );
      }),
    ),
  );
}
