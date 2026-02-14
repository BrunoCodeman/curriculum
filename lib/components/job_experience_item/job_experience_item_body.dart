import 'package:curriculum/models/job_experience.dart';
import 'package:flutter/widgets.dart';

class JobExperienceItemBody extends StatelessWidget {
  final JobExperience jobExperience;
  const JobExperienceItemBody({required this.jobExperience, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 50),
      child: Text(jobExperience.description),
    );
  }
}
