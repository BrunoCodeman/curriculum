class JobExperience {
  final String companyLogoUrl;
  final String companyName;
  final DateTime startDate;
  final DateTime endDate;
  final String description;
  final String skills;

  const JobExperience({
    required this.companyLogoUrl,
    required this.companyName,
    required this.description,
    required this.startDate,
    required this.endDate,
    required this.skills,
  });
}
