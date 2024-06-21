import 'package:curriculum/models/lecture.dart';

import 'job_experience.dart';
import 'language.dart';
import 'personal_data.dart';

class Curriculum {
  final List<JobExperience> experiences;
  final List<Language> languages;
  final List<Lecture> lectures;
  final PersonalData personalData;
  final String pictureUrl;
  final String intro;

  const Curriculum({
    required this.pictureUrl,
    required this.experiences,
    required this.lectures,
    required this.languages,
    required this.personalData,
    required this.intro,
  });

  List<String> getSkills() =>
      Set<String>.from(experiences.map((_) => _.skills)).toList();
}
