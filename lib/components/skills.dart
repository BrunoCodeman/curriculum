import 'package:curriculum/components/star_evaluation.dart';
import 'package:curriculum/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class Skills extends StatelessWidget {
  const Skills({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: Column(
          children: [
            const Align(
              alignment: Alignment.topLeft,
              child: Text(
                "Language Skills",
                style:
                    TextStyle(fontWeight: FontWeight.bold, fontFamily: "Noto"),
              ),
            ),
            ...languageSkills.entries
                .map((e) => StarEvaluation(label: e.key, rate: e.value)),
          ],
        ),
      ),
    );
  }
}
