
import 'package:curriculum/components/header.dart';
import 'package:curriculum/constants.dart';
import 'package:flutter/material.dart';

class CurriculumPage extends StatefulWidget {
  const CurriculumPage({super.key});

  @override
  State<CurriculumPage> createState() => _CurriculumPageState();
}

class _CurriculumPageState extends State<CurriculumPage> {
  var _curriculum = curriculums['en'];
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Header(personalData: _curriculum!.personalData),
        DropdownMenu<SelectedLanguage>(
          dropdownMenuEntries: _buildDropdownMenuEntries(),
          onSelected: (value) {
            if (value != null) {
              setState(() {
                _curriculum = curriculums[value.name];
              });
            } else {
              print('no value');
            }
          },
        )
      ],
    );
  }

  List<DropdownMenuEntry<SelectedLanguage>> _buildDropdownMenuEntries() {
    return SelectedLanguage.values
        .map((e) => DropdownMenuEntry(value: e, label: e.name))
        .toList();
  }
}
