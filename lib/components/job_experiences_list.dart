import 'package:curriculum/components/job_experience_item.dart';
import 'package:curriculum/components/job_experience_item/rotating_card.dart';
import 'package:flutter/material.dart';

import '../models/job_experience.dart';

class JobExperiencesList extends StatefulWidget {
  final List<JobExperience> experiences;

  const JobExperiencesList({required this.experiences, super.key});

  @override
  State<JobExperiencesList> createState() => _JobExperiencesListState();
}

class _JobExperiencesListState extends State<JobExperiencesList> {
  final TextEditingController keyWordController = TextEditingController();
  int index = 0;
  List<JobExperience> exhibitedExperiences = [];

  @override
  void initState() {
    super.initState();
    exhibitedExperiences = widget.experiences;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Column(
        children: [
          TextField(
            decoration: InputDecoration(
                helperText: "Search by keyword",
                prefixIconConstraints: BoxConstraints.tight(Size.infinite)),
            showCursor: true,
            controller: keyWordController,
            onChanged: (value) {
              if (value == "") {
                setState(() {
                  exhibitedExperiences = widget.experiences;
                });
              }
              if (value.length > 2) {
                setState(() {
                  exhibitedExperiences = widget.experiences
                      .where((e) =>
                          e.description
                              .toLowerCase()
                              .contains(value.toLowerCase()) ||
                          e.companyName
                              .toLowerCase()
                              .contains(value.toLowerCase()) ||
                          e.skills.any((s) =>
                              s.toLowerCase().contains(value.toLowerCase())))
                      .toList();
                  index = 0;
                });
              }
            },
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              child: Row(
                children: [
                  IconButton.filled(
                      onPressed: () {
                        final isFirstValue = index < 1;
                        setState(() {
                          index = isFirstValue
                              ? exhibitedExperiences.length - 1
                              : index - 1;
                        });
                      },
                      icon: const Icon(Icons.arrow_back)),
                  Flexible(
                    child: exhibitedExperiences.isEmpty
                        ? const Text("Nothing found")
                        : JobExperienceItem(
                            jobExperience: exhibitedExperiences[index]),
                  ),
                  IconButton.filled(
                      onPressed: () {
                        final hasNext =
                            index < (exhibitedExperiences.length - 1);
                        setState(() {
                          index = hasNext ? index + 1 : 0;
                        });
                      },
                      icon: const Icon(Icons.arrow_forward)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
