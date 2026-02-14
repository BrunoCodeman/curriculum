import 'package:curriculum/components/mobile_header.dart';
import 'package:curriculum/models/curriculum.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class MobileCurriculumPage extends StatefulWidget {
  final Curriculum curriculum;
  const MobileCurriculumPage({required this.curriculum, super.key});

  @override
  State<MobileCurriculumPage> createState() => _MobileCurriculumPageState();
}

class _MobileCurriculumPageState extends State<MobileCurriculumPage> {
  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints.expand(),
      child: Column(
        children: [
          MobileHeader(personalData: widget.curriculum.personalData),
        ],
      ),
    );
  }
}
