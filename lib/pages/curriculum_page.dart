import 'package:curriculum/components/header.dart';
import 'package:curriculum/components/intro.dart';
import 'package:curriculum/components/job_experiences_list.dart';
import 'package:curriculum/components/lectures_list.dart';
import 'package:curriculum/components/skills.dart';
import 'package:flutter/material.dart';

import '../models/curriculum.dart';

class CurriculumPage extends StatefulWidget {
  final Curriculum curriculum;
  const CurriculumPage({required this.curriculum, super.key});

  @override
  State<CurriculumPage> createState() => _CurriculumPageState();
}

class _CurriculumPageState extends State<CurriculumPage> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Flexible(
          flex: 2,
          child: Header(personalData: widget.curriculum.personalData),
        ),
        Flexible(
          flex: 1,
          child: Intro(content: widget.curriculum.intro),
        ),
        Flexible(
          flex: 2,
          child: Row(
            children: [
              const Flexible(flex: 1, child: Skills()),
              Flexible(
                flex: 2,
                child: JobExperiencesList(
                    experiences: widget.curriculum.experiences),
              ),
            ],
          ),
        ),
        // const Flexible(
        //   child: LecturesList(
        //     lectures: [],
        //   ),
        // )
      ],
    );
  }
}
