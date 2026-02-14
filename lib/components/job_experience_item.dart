import 'package:curriculum/components/job_experience_item/job_experience_item_body.dart';
import 'package:curriculum/components/job_experience_item/job_experience_item_header.dart';
import 'package:curriculum/components/job_experience_item/rotating_card.dart';
import 'package:flutter/material.dart';
import '../models/job_experience.dart';

class JobExperienceItem extends StatelessWidget {
  final JobExperience jobExperience;
  const JobExperienceItem({required this.jobExperience, super.key});

  @override
  Widget build(BuildContext context) {
    return RotatingCard(
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              flex: 1,
              child: JobExperienceItemHeader(jobExperience: jobExperience),
            ),
            Flexible(
              flex: 2,
              child: JobExperienceItemBody(jobExperience: jobExperience),
            ),
          ],
        ),
      ),
    );
  }
}
