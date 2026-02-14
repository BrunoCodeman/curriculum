import 'package:curriculum/models/job_experience.dart';
import 'package:intl/intl.dart';
import 'package:flutter/widgets.dart';

class JobExperienceItemHeader extends StatelessWidget {
  final JobExperience jobExperience;
  const JobExperienceItemHeader({required this.jobExperience, super.key});

  @override
  Widget build(BuildContext context) {
    final fmt = DateFormat('yyyy-MM-dd');
    return Row(
      children: [
        Flexible(
          flex: 1,
          child: Image(
            fit: BoxFit.cover,
            image: AssetImage(jobExperience.companyLogoUrl),
          ),
        ),
        Flexible(
          flex: 8,
          child: Column(
            children: [
              Text(
                jobExperience.companyName,
                style: const TextStyle(
                    fontFamily: "Noto", fontWeight: FontWeight.bold),
              ),
              Text(
                '${fmt.format(jobExperience.startDate)} - ${fmt.format(jobExperience.endDate)}',
              ),
            ],
          ),
        ),
      ],
    );
  }
}
